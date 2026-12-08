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
#   - the shell theme (user-theme extension name + enabled-extensions) in
#     99-shell-theme, installing the extension system-wide if needed: the
#     greeter loads system extensions only, so a home-installed user-theme
#     extension never affects its (compiled-in, stock) shell theme.
#   - stale theme keys stripped from the greeter seat user db
#     (/var/lib/gdm/seat0/config/dconf/user), which outranks the system
#     databases (see cleanup_seat_dconf).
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

update_gdm_shell_theme() {
    local shell_theme="$1" ext_source="$2" greeter_enabled="$3" changed

    if ! command -v doas >/dev/null 2>&1 || ! command -v dconf >/dev/null 2>&1; then
        echo "Warning: doas/dconf not found; GDM shell theme not synced" >&2
        log "Warning: doas/dconf not found; GDM shell theme not synced"
        return 1
    fi

    changed=$(doas bash -c '
        name="$1"; ext_src="$2"; enabled_arg="$3"
        uuid="user-theme@gnome-shell-extensions.gcampax.github.com"
        ext_sys="/usr/share/gnome-shell/extensions/$uuid"
        q=$(printf "\047")

        compile_dbs() {
            local db
            for db in local gdm; do
                dconf compile "/etc/dconf/db/$db.new" "/etc/dconf/db/$db.d" \
                    && chown root:root "/etc/dconf/db/$db.new" \
                    && chmod 644 "/etc/dconf/db/$db.new" \
                    && { command -v restorecon >/dev/null 2>&1 && restorecon "/etc/dconf/db/$db.new" || true; } \
                    && mv -f "/etc/dconf/db/$db.new" "/etc/dconf/db/$db" \
                    || return 1
            done
        }

        if [[ -z "$name" ]]; then
            removed=0
            for db in local gdm; do
                f="/etc/dconf/db/$db.d/99-shell-theme"
                if [[ -f "$f" ]]; then
                    rm -f "$f" || exit 1
                    removed=1
                fi
            done
            if [[ "$removed" == 1 ]]; then
                compile_dbs || exit 1
                echo changed
            fi
            exit 0
        fi

        changed=0
        if [[ ! -d "$ext_sys" ]]; then
            if [[ -n "$ext_src" && -d "$ext_src" ]]; then
                mkdir -p "$(dirname "$ext_sys")" || exit 1
                rm -rf "$ext_sys.new" || exit 1
                cp -aL "$ext_src" "$ext_sys.new" || exit 1
                chown -R root:root "$ext_sys.new" || exit 1
                chmod -R a+rX "$ext_sys.new" || exit 1
                if command -v restorecon >/dev/null 2>&1; then
                    restorecon -R "$ext_sys.new" || true
                fi
                mv "$ext_sys.new" "$ext_sys" || exit 1
                if [[ -d "$ext_sys/schemas" ]] && command -v glib-compile-schemas >/dev/null 2>&1; then
                    glib-compile-schemas "$ext_sys/schemas" || true
                fi
                changed=1
            else
                echo "Warning: user-theme extension not installed system-wide and no source found; GDM shell theme not synced" >&2
                exit 0
            fi
        fi

        desired_enabled=""
        if [[ "$enabled_arg" == "@as []" ]]; then
            desired_enabled="[$q$uuid$q]"
        elif [[ "$enabled_arg" =~ ^\[.*\]$ ]]; then
            inner="${enabled_arg#\[}"; inner="${inner%\]}"
            if [[ -z "$inner" ]]; then
                desired_enabled="[$q$uuid$q]"
            elif [[ "$inner" == *"$uuid"* ]]; then
                desired_enabled="$enabled_arg"
            else
                desired_enabled="[$inner, $q$uuid$q]"
            fi
        fi

        expected=$(printf "[org/gnome/shell/extensions/user-theme]\nname=\047%s\047\n" "$name")
        if [[ -n "$desired_enabled" ]]; then
            expected=$(printf "%s\n[org/gnome/shell]\nenabled-extensions=%s\n" "$expected" "$desired_enabled")
        fi

        for db in local gdm; do
            f="/etc/dconf/db/$db.d/99-shell-theme"
            if [[ ! -f "$f" ]] || [[ "$(cat "$f")" != "$expected" ]]; then
                changed=1
            fi
        done
        if [[ "$changed" == 0 ]]; then
            exit 0
        fi

        for db in local gdm; do
            mkdir -p "/etc/dconf/db/$db.d" || exit 1
            printf "%s\n" "$expected" | tee "/etc/dconf/db/$db.d/99-shell-theme" >/dev/null || exit 1
            chmod 644 "/etc/dconf/db/$db.d/99-shell-theme" || exit 1
        done

        compile_dbs || exit 1
        echo changed
    ' _ "$shell_theme" "$ext_source" "$greeter_enabled") || return 1

    if [[ -n "$changed" ]]; then
        if [[ -n "$shell_theme" ]]; then
            log "GDM: Updated shell theme to $shell_theme"
        else
            log "GDM: Cleared shell theme"
        fi
    fi
}

cleanup_seat_dconf() {
    # The greeter's own user db (seat0, owned by the dynamic gdm-greeter
    # user) outranks every system db. Tools such as gdm-settings write
    # theme keys there; a stale cursor-theme there (e.g. an old Sage)
    # silently overrides the synced system value. Strip theme keys from a
    # staging copy (isolated dconf profile + private bus) and install the
    # cleaned db back, preserving ownership/mode. Other keys are kept.
    local seat_db=/var/lib/gdm/seat0/config/dconf/user tmp key val owner mode
    local -a keys present
    keys=(
        /org/gnome/desktop/interface/cursor-theme
        /org/gnome/desktop/interface/gtk-theme
        /org/gnome/desktop/interface/icon-theme
        /org/gnome/shell/enabled-extensions
        /org/gnome/shell/extensions/user-theme/name
    )

    doas test -f "$seat_db" 2>/dev/null || return 0
    if ! command -v dbus-run-session >/dev/null 2>&1; then
        echo "Warning: dbus-run-session not found; greeter seat dconf not checked" >&2
        return 0
    fi

    tmp=$(mktemp -d) || return 1
    if ! doas cp "$seat_db" "$tmp/user0" 2>/dev/null; then
        echo "Warning: could not copy greeter seat dconf; skipping cleanup" >&2
        rm -rf "$tmp"
        return 0
    fi
    mkdir -p "$tmp/xdg/dconf"
    cp "$tmp/user0" "$tmp/xdg/dconf/user"
    chmod 644 "$tmp/xdg/dconf/user"
    printf 'user-db:user\n' > "$tmp/onlyuser.profile"

    present=()
    for key in "${keys[@]}"; do
        val=$(env XDG_CONFIG_HOME="$tmp/xdg" DCONF_PROFILE="$tmp/onlyuser.profile" \
            dconf read "$key" 2>/dev/null || true)
        [[ -n "$val" ]] && present+=("$key")
    done
    if [[ ${#present[@]} == 0 ]]; then
        rm -rf "$tmp"
        return 0
    fi

    env XDG_CONFIG_HOME="$tmp/xdg" DCONF_PROFILE="$tmp/onlyuser.profile" \
        dbus-run-session -- bash -c 'for k in "$@"; do dconf reset -f "$k"; done' _ "${present[@]}" \
        >/dev/null 2>&1

    for key in "${present[@]}"; do
        val=$(env XDG_CONFIG_HOME="$tmp/xdg" DCONF_PROFILE="$tmp/onlyuser.profile" \
            dconf read "$key" 2>/dev/null || true)
        if [[ -n "$val" ]]; then
            echo "Warning: could not clear $key from greeter seat dconf staging copy" >&2
            rm -rf "$tmp"
            return 1
        fi
    done

    owner=$(doas stat -c '%u:%g' "$seat_db")
    mode=$(doas stat -c '%a' "$seat_db")
    if ! doas cp "$tmp/xdg/dconf/user" "$seat_db"; then
        echo "Warning: could not install cleaned greeter seat dconf" >&2
        rm -rf "$tmp"
        return 1
    fi
    doas chown "$owner" "$seat_db" >/dev/null 2>&1 || true
    doas chmod "$mode" "$seat_db" >/dev/null 2>&1 || true
    if command -v restorecon >/dev/null 2>&1; then
        doas restorecon "$seat_db" >/dev/null 2>&1 || true
    fi
    log "GDM: Removed stale theme keys from greeter seat dconf: ${present[*]}"
    rm -rf "$tmp"
}

main() {
    local theme size source_dir gtk_theme icon_theme gtk_source icon_source shell_theme ext_source greeter_enabled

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

    # The greeter's look is its gnome-shell theme, not the gtk theme: it
    # only loads system extensions, so mirror the session user-theme name
    # (and install the extension system-wide if needed). An empty session
    # name clears the greeter shell theme again.
    shell_theme=$(dconf read /org/gnome/shell/extensions/user-theme/name 2>/dev/null | tr -d "'")
    if [[ -n "$shell_theme" && ! "$shell_theme" =~ ^[A-Za-z0-9._-]+$ ]]; then
        echo "Warning: unexpected shell theme '$shell_theme'; GDM shell theme sync skipped" >&2
        log "Warning: unexpected shell theme '$shell_theme'; GDM shell theme sync skipped"
        return 0
    fi

    ext_source=""
    if [[ ! -d "/usr/share/gnome-shell/extensions/user-theme@gnome-shell-extensions.gcampax.github.com" \
       && -d "$HOME/.local/share/gnome-shell/extensions/user-theme@gnome-shell-extensions.gcampax.github.com" ]]; then
        ext_source="$HOME/.local/share/gnome-shell/extensions/user-theme@gnome-shell-extensions.gcampax.github.com"
    fi
    greeter_enabled=""
    if [[ -n "$shell_theme" ]]; then
        greeter_enabled=$(doas -u gdm env DCONF_PROFILE=gdm XDG_CONFIG_HOME=/var/lib/gdm/seat0/config HOME=/var/lib/gdm \
            gsettings get org.gnome.shell enabled-extensions 2>/dev/null || true)
        case "$greeter_enabled" in
            "@as []") ;;
            "["*"]") ;;
            *) greeter_enabled="" ;;
        esac
    fi
    update_gdm_shell_theme "$shell_theme" "$ext_source" "$greeter_enabled" \
        || echo "Warning: could not sync GDM shell theme '$shell_theme'" >&2

    cleanup_seat_dconf \
        || echo "Warning: could not clean greeter seat dconf" >&2
}

main "$@"
