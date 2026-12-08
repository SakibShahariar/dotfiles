#!/usr/bin/env bash
# Watch cursor theme changes via dconf and sync them to GDM.
#
# Triggered by cursor-watch.path whenever ~/.config/dconf/user changes.
# A manual change (GNOME Tweaks, gsettings) previously only reached
# AccountsService (XCursorTheme/XCursorSize), which the greeter ignores:
# gnome-shell running as user `gdm` reads its own dconf stack and falls
# back to the system databases. So this watcher now also mirrors the
# theme into the GDM-visible locations, exactly as cursor_matugen.sh
# does for wallpaper-driven changes:
#   - theme files in /usr/share/icons/ (copied if only installed
#     user-locally, dereferencing symlinks; the user copies are
#     unreadable by `gdm`)
#   - /etc/dconf/db/{local,gdm}.d/99-cursor-theme, both databases
#     recompiled atomically (never `dconf update`, which broadcasts
#     change events to the live shell)
#   - Xcursor default-theme files under /usr/share/icons/default/ and
#     /var/lib/gdm/.icons/default/
#   - gtk-theme / icon-theme in /etc/dconf/db/{local,gdm}.d/99-{gtk,icon}-theme
#     (same atomic recompile; `Adwaita` gtk needs no on-disk theme), with
#     theme files installed dereferenced under /usr/share/{themes,icons} —
#     a system copy that merely symlinks back into $HOME is unreadable by
#     `gdm` and gets reinstalled from its source.
# Every privileged write is preceded by a root-side up-to-date check,
# so bursts of dconf writes converge in a single sync and repeat runs
# are no-ops. Takes effect at the next greeter start (logout/reboot).
# See docs/material-bibata-cursor.md.
#
# shellcheck disable=SC2016 # single-quoted doas blocks run under root's bash

ACCOUNTS_FILE="/var/lib/AccountsService/users/sakib"
LOG_FILE="$HOME/.cursor-watch.log"

log() {
    echo "$(date): $*" >> "$LOG_FILE"
}

update_accounts() {
    local theme="$1" size="$2" changed

    # /var/lib/AccountsService/users is 0700 root:root, so the "already up to
    # date" check must run as root. Checking it as the normal user always
    # fails, rewrites the file on every dconf change, and floods the path
    # unit with starts until systemd hits its start limit.
    changed=$(doas bash -c '
        f="$1"
        theme="$2"
        size="$3"

        if grep -qxF "XCursorTheme=$theme" "$f" && grep -qxF "XCursorSize=$size" "$f"; then
            exit 0
        fi

        if [[ ! -f "$f" ]]; then
            printf "[User]\n" > "$f"
        elif ! grep -q "^\[User\]" "$f"; then
            sed -i "1i [User]" "$f"
        fi

        if grep -q "^XCursorTheme=" "$f"; then
            sed -i "s|^XCursorTheme=.*|XCursorTheme=$theme|" "$f"
        else
            sed -i "/^\[User\]/a XCursorTheme=$theme" "$f"
        fi

        if grep -q "^XCursorSize=" "$f"; then
            sed -i "s|^XCursorSize=.*|XCursorSize=$size|" "$f"
        else
            sed -i "/^\[User\]/a XCursorSize=$size" "$f"
        fi

        chown root:root "$f"
        chmod 644 "$f"
        chcon -t accountsd_var_lib_t "$f" 2>/dev/null || true
        echo changed
    ' _ "$ACCOUNTS_FILE" "$theme" "$size") || return 1

    if [[ -n "$changed" ]]; then
        log "Updated to $theme (size $size)"
    fi
}

find_theme_dir() {
    local theme="$1" dir
    for dir in "${XDG_DATA_HOME:-$HOME/.local/share}/icons" "$HOME/.icons" "/usr/share/icons"; do
        if [[ -d "$dir/$theme" ]]; then
            printf '%s\n' "$dir"
            return 0
        fi
    done
    return 1
}

update_gdm() {
    local theme="$1" size="$2" source_dir="$3" changed

    if ! command -v doas >/dev/null 2>&1 || ! command -v dconf >/dev/null 2>&1; then
        echo "Warning: doas/dconf not found; GDM cursor not synced to $theme" >&2
        log "Warning: doas/dconf not found; GDM cursor not synced to $theme"
        return 1
    fi

    changed=$(doas bash -c '
        theme="$1"
        size="$2"
        src="$3"
        sysdir="/usr/share/icons/$theme"

        # \047 is a single quote; it cannot appear literally inside this
        # single-quoted block.
        expected=$(printf "[org/gnome/desktop/interface]\ncursor-theme=\047%s\047\ncursor-size=%s\n" "$theme" "$size")

        up_to_date=1
        for db in local gdm; do
            f="/etc/dconf/db/$db.d/99-cursor-theme"
            if [[ ! -f "$f" ]] || [[ "$(cat "$f")" != "$expected" ]]; then
                up_to_date=0
            fi
        done
        for f in /usr/share/icons/default/index.theme /var/lib/gdm/.icons/default/index.theme; do
            grep -qxF "Inherits=$theme" "$f" 2>/dev/null || up_to_date=0
        done
        [[ -d "$sysdir" ]] || up_to_date=0
        if [[ "$up_to_date" == 1 ]]; then
            exit 0
        fi

        # Install user-local themes system-wide (dereference the symlink
        # farms under ~/.local/share/icons so `gdm` can read them).
        if [[ ! -d "$sysdir" ]]; then
            cp -aL "$src" "$sysdir" || exit 1
            chown -R root:root "$sysdir" || exit 1
            chmod -R a+rX "$sysdir" || exit 1
            if command -v restorecon >/dev/null 2>&1; then
                restorecon -R "$sysdir" || true
            fi
        fi

        for db in local gdm; do
            mkdir -p "/etc/dconf/db/$db.d" || exit 1
            printf "[org/gnome/desktop/interface]\ncursor-theme=\047%s\047\ncursor-size=%s\n" "$theme" "$size" \
                | tee "/etc/dconf/db/$db.d/99-cursor-theme" >/dev/null || exit 1
            chmod 644 "/etc/dconf/db/$db.d/99-cursor-theme" || exit 1
        done

        # Xcursor default-theme fallback (used by the greeter and Xwayland
        # apps that ignore GSettings).
        f=/usr/share/icons/default/index.theme
        mkdir -p "$(dirname "$f")" /var/lib/gdm/.icons/default || exit 1
        if [[ -f "$f" && ! -f "$f.bak" ]]; then
            cp -a "$f" "$f.bak" || true
        fi
        for f in /usr/share/icons/default/index.theme /var/lib/gdm/.icons/default/index.theme; do
            printf "[Icon Theme]\nName=Default\nComment=Default Cursor Theme\nInherits=%s\n" "$theme" > "$f" || exit 1
            chown root:root "$f" || exit 1
            chmod 644 "$f" || exit 1
            if command -v restorecon >/dev/null 2>&1; then
                restorecon "$f" || true
            fi
        done

        # Both dbs are compiled without `dconf update`: it broadcasts
        # GSettings path-change events that can crash the live shell. A
        # fresh greeter reads the new file at login; the running session
        # is left undisturbed.
        for db in local gdm; do
            dconf compile "/etc/dconf/db/$db.new" "/etc/dconf/db/$db.d" \
                && chown root:root "/etc/dconf/db/$db.new" \
                && chmod 644 "/etc/dconf/db/$db.new" \
                && { command -v restorecon >/dev/null 2>&1 && restorecon "/etc/dconf/db/$db.new" || true; } \
                && mv -f "/etc/dconf/db/$db.new" "/etc/dconf/db/$db" \
                || exit 1
        done

        echo changed
    ' _ "$theme" "$size" "$source_dir/$theme") || return 1

    if [[ -n "$changed" ]]; then
        log "GDM: Updated to $theme (size $size)"
    fi
}

find_gtk_theme_dir() {
    local theme="$1" dir
    # System copy first (it may still need dereferencing); ~/.local/share/
    # themes is last because on this machine it holds only a gnome-shell
    # stub for Material-Gnome, while ~/.themes holds the full gtk theme.
    for dir in "/usr/share/themes" "$HOME/.themes" "${XDG_DATA_HOME:-$HOME/.local/share}/themes"; do
        if [[ -d "$dir/$theme" ]]; then
            printf '%s\n' "$dir"
            return 0
        fi
    done
    return 1
}

update_gdm_themes() {
    local gtk_theme="$1" icon_theme="$2" gtk_source="$3" icon_source="$4" changed

    if ! command -v doas >/dev/null 2>&1 || ! command -v dconf >/dev/null 2>&1; then
        echo "Warning: doas/dconf not found; GDM gtk/icon themes not synced" >&2
        log "Warning: doas/dconf not found; GDM gtk/icon themes not synced"
        return 1
    fi

    changed=$(doas bash -c '
        gtk="$1"; icon="$2"; gtk_src="$3"; icon_src="$4"
        gtk_sys="/usr/share/themes/$gtk"
        icon_sys="/usr/share/icons/$icon"

        needs_install() {
            [[ -d "$1" ]] || return 0
            if find "$1" -type l -exec readlink -f {} + 2>/dev/null | grep -q "^/home/"; then
                return 0
            fi
            return 1
        }

        install_theme() {
            local src="$1" sys="$2"
            [[ -n "$src" && -d "$src" ]] || return 1
            rm -rf "$sys.new" || return 1
            cp -aL "$src" "$sys.new" || return 1
            chown -R root:root "$sys.new" || return 1
            chmod -R a+rX "$sys.new" || return 1
            if command -v restorecon >/dev/null 2>&1; then
                restorecon -R "$sys.new" || true
            fi
            rm -rf "$sys" || return 1
            mv "$sys.new" "$sys" || return 1
        }

        changed=0

        do_gtk=0
        if [[ "$gtk" == "Adwaita" && -z "$gtk_src" && ! -d "$gtk_sys" ]]; then
            do_gtk=1
        elif needs_install "$gtk_sys"; then
            if install_theme "$gtk_src" "$gtk_sys"; then
                do_gtk=1; changed=1
            else
                echo "Warning: gtk theme $gtk not installed system-wide and no readable source; skipping" >&2
            fi
        else
            do_gtk=1
        fi

        do_icon=0
        if needs_install "$icon_sys"; then
            if install_theme "$icon_src" "$icon_sys"; then
                do_icon=1; changed=1
            else
                echo "Warning: icon theme $icon not installed system-wide and no readable source; skipping" >&2
            fi
        else
            do_icon=1
        fi

        if [[ "$do_gtk" == 1 ]]; then
            expected=$(printf "[org/gnome/desktop/interface]\ngtk-theme=\047%s\047\n" "$gtk")
            for db in local gdm; do
                f="/etc/dconf/db/$db.d/99-gtk-theme"
                if [[ ! -f "$f" ]] || [[ "$(cat "$f")" != "$expected" ]]; then
                    changed=1
                fi
            done
        fi
        if [[ "$do_icon" == 1 ]]; then
            expected=$(printf "[org/gnome/desktop/interface]\nicon-theme=\047%s\047\n" "$icon")
            for db in local gdm; do
                f="/etc/dconf/db/$db.d/99-icon-theme"
                if [[ ! -f "$f" ]] || [[ "$(cat "$f")" != "$expected" ]]; then
                    changed=1
                fi
            done
        fi

        if [[ "$changed" == 0 ]]; then
            exit 0
        fi

        for db in local gdm; do
            mkdir -p "/etc/dconf/db/$db.d" || exit 1
            if [[ "$do_gtk" == 1 ]]; then
                printf "[org/gnome/desktop/interface]\ngtk-theme=\047%s\047\n" "$gtk" \
                    | tee "/etc/dconf/db/$db.d/99-gtk-theme" >/dev/null || exit 1
                chmod 644 "/etc/dconf/db/$db.d/99-gtk-theme" || exit 1
            fi
            if [[ "$do_icon" == 1 ]]; then
                printf "[org/gnome/desktop/interface]\nicon-theme=\047%s\047\n" "$icon" \
                    | tee "/etc/dconf/db/$db.d/99-icon-theme" >/dev/null || exit 1
                chmod 644 "/etc/dconf/db/$db.d/99-icon-theme" || exit 1
            fi
        done

        for db in local gdm; do
            dconf compile "/etc/dconf/db/$db.new" "/etc/dconf/db/$db.d" \
                && chown root:root "/etc/dconf/db/$db.new" \
                && chmod 644 "/etc/dconf/db/$db.new" \
                && { command -v restorecon >/dev/null 2>&1 && restorecon "/etc/dconf/db/$db.new" || true; } \
                && mv -f "/etc/dconf/db/$db.new" "/etc/dconf/db/$db" \
                || exit 1
        done

        echo changed
    ' _ "$gtk_theme" "$icon_theme" "$gtk_source" "$icon_source") || return 1

    if [[ -n "$changed" ]]; then
        log "GDM: Updated gtk-theme=$gtk_theme icon-theme=$icon_theme"
    fi
}

main() {
    local theme size source_dir gtk_theme icon_theme gtk_source icon_source

    theme=$(gsettings get org.gnome.desktop.interface cursor-theme | tr -d "'")
    size=$(gsettings get org.gnome.desktop.interface cursor-size)

    if [[ ! "$theme" =~ ^[A-Za-z0-9._-]+$ || ! "$size" =~ ^[0-9]+$ ]]; then
        echo "Warning: unexpected cursor-theme/size '$theme'/$size; not syncing" >&2
        log "Warning: unexpected cursor-theme/size '$theme'/$size; not syncing"
        return 1
    fi

    update_accounts "$theme" "$size" \
        || echo "Warning: could not update AccountsService cursor for $theme" >&2

    if source_dir=$(find_theme_dir "$theme"); then
        update_gdm "$theme" "$size" "$source_dir" \
            || echo "Warning: could not sync GDM cursor theme $theme" >&2
    else
        echo "Warning: cursor theme '$theme' not found in any icons directory; GDM sync skipped" >&2
        log "Warning: cursor theme '$theme' not found; GDM sync skipped"
    fi

    gtk_theme=$(gsettings get org.gnome.desktop.interface gtk-theme | tr -d "'")
    icon_theme=$(gsettings get org.gnome.desktop.interface icon-theme | tr -d "'")

    if [[ ! "$gtk_theme" =~ ^[A-Za-z0-9._-]+$ || ! "$icon_theme" =~ ^[A-Za-z0-9._-]+$ ]]; then
        echo "Warning: unexpected gtk-theme/icon-theme '$gtk_theme'/$icon_theme; GDM theme sync skipped" >&2
        log "Warning: unexpected gtk-theme/icon-theme '$gtk_theme'/$icon_theme; GDM theme sync skipped"
        return 0
    fi

    gtk_source=$(find_gtk_theme_dir "$gtk_theme" || true)
    icon_source=$(find_theme_dir "$icon_theme" || true)
    update_gdm_themes "$gtk_theme" "$icon_theme" \
        "${gtk_source:+$gtk_source/$gtk_theme}" \
        "${icon_source:+$icon_source/$icon_theme}" \
        || echo "Warning: could not sync GDM gtk/icon themes $gtk_theme/$icon_theme" >&2
}

main "$@"
