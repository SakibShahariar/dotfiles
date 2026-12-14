#!/usr/bin/env bash
set -uo pipefail

# Grad duotone theme recolor — runs after matugen regenerates the accent.
# 1. Re-color Material-Grad's ColorScheme-flagged SVGs (folders + ~963 apps)
# 2. Regenerate the 10 duotone app icons from Papirus sources via mono-icons.py
# 3. Rebuild the icon cache

# Resolve the project from an explicit override or the installed theme
# symlink. Do not assume a particular clone location.
mono_theme="${XDG_DATA_HOME:-$HOME/.local/share}/icons/Material-Grad"
if [[ ! -e "$mono_theme" && -e "$HOME/.icons/Material-Grad" ]]; then
    mono_theme="$HOME/.icons/Material-Grad"
fi
if [[ -n ${MATERICIOUS_PROJECT:-} ]]; then
    project=$MATERICIOUS_PROJECT
elif [[ -L "$mono_theme" ]]; then
    theme_realpath=$(readlink -f -- "$mono_theme" 2>/dev/null || true)
    if [[ -n "$theme_realpath" ]]; then
        project=$(dirname -- "$theme_realpath")
    else
        echo "grad_icon: cannot resolve $mono_theme; set MATERICIOUS_PROJECT" >&2
        exit 1
    fi
else
    script_dir=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)
    project=$script_dir
fi
repo=$project
colors_file="$HOME/.config/matugen/matugen-colors.css"
state="$HOME/.local/share/matugen-icon-themes/state"

if [[ ! -f "$repo/mono-icons.py" || ! -d "$repo/sources" ]]; then
    echo "grad_icon: project root '$repo' must contain mono-icons.py and sources/; set MATERICIOUS_PROJECT" >&2
    exit 1
fi
if [[ ! -d "$mono_theme/apps/scalable" || ! -d "$mono_theme/places" ]]; then
    echo "grad_icon: installed theme is missing apps/scalable or places under $mono_theme" >&2
    exit 1
fi
if ! mkdir -p -- "$(dirname -- "$state")"; then
    echo "grad_icon: cannot create state directory" >&2
    exit 1
fi
if [[ ! -w "$(dirname -- "$state")" ]]; then
    echo "grad_icon: state directory is not writable" >&2
    exit 1
fi
if [[ ! -f "$colors_file" ]]; then
    echo "grad_icon: matugen colors file not found at $colors_file" >&2
    exit 1
fi

required_commands=(rg grep tr head find xargs sed nproc gsettings python3 mktemp gtk-update-icon-cache)
missing_commands=()
for command_name in "${required_commands[@]}"; do
    command -v "$command_name" >/dev/null 2>&1 || missing_commands+=("$command_name")
done
if (( ${#missing_commands[@]} > 0 )); then
    printf 'grad_icon: missing required command(s): %s\n' "${missing_commands[*]}" >&2
    exit 1
fi

active=""
theme_switched=0
jobs_file=""
state_tmp=""
cleanup() {
    if [[ -n "${jobs_file:-}" ]]; then
        rm -f -- "$jobs_file"
    fi
    if [[ -n "${state_tmp:-}" ]]; then
        rm -f -- "$state_tmp"
    fi
    if [[ "${theme_switched:-0}" == "1" && -n "${active:-}" ]]; then
        gsettings set org.gnome.desktop.interface icon-theme "$active" ||
            echo "grad_icon: failed to restore icon theme '$active'" >&2
    fi
}
trap cleanup EXIT

# ── 1. Read matugen accent ──────────────────────────────────────────────────
target_hex=""
on_primary_hex=""
colors_css=$(<"$colors_file")
if [[ $colors_css =~ (--primary:[[:space:]]*#([0-9a-fA-F]{6})) ]]; then
    target_hex=#${BASH_REMATCH[2]}
fi
if [[ $colors_css =~ (--on_primary:[[:space:]]*#([0-9a-fA-F]{6})) ]]; then
    on_primary_hex=#${BASH_REMATCH[2]}
fi
[[ -n "$target_hex" && -n "$on_primary_hex" ]] || exit 1

# ── 2. Read previous accent state ──────────────────────────────────────────
old_hex=""
old_on=""
if [[ -f $state ]]; then
    { read -r old_hex; read -r old_on; } < "$state"
fi

# Detect what accent is actually on disk (self-heal on partial/failed swap).
actual_hex=""
actual_on=""
color_src=$(rg -l -F "ColorScheme-Highlight" "$mono_theme/apps" -g '*.svg' 2>/dev/null | head -1)
if [[ -n "$color_src" ]]; then
    actual_hex=$(grep -ozP 'ColorScheme-Highlight\s*\{\s*color:\s*\K#[0-9a-fA-F]+' "$color_src" | tr '\0' '\n' | head -1)
fi
bg_src=$(rg -l -F "ColorScheme-Background" "$mono_theme/apps" -g '*.svg' 2>/dev/null | head -1)
if [[ -n "$bg_src" ]]; then
    actual_on=$(grep -ozP 'ColorScheme-Background\s*\{\s*color:\s*\K#[0-9a-fA-F]+' "$bg_src" | tr '\0' '\n' | head -1)
fi

# Fast path: accent unchanged on disk AND emblem matches → skip the ColorScheme
# sweep; the duotone regeneration below always runs (10 icons, cheap) so icons
# hardened to the current accent always exist.
if [[ -n "$actual_hex" && "$actual_hex" == "$target_hex" && "$old_hex" == "$target_hex" && "$old_on" == "$on_primary_hex" ]]; then
    need_sweep=0
else
    need_sweep=1
    # Repair: swap from the color that is really in the files, not the
    # state-tracked one.
    if [[ -n "$actual_hex" && "$actual_hex" != "$target_hex" ]]; then
        old_hex="$actual_hex"
    fi
    if [[ -n "$actual_on" && "$actual_on" != "$on_primary_hex" ]]; then
        old_on="$actual_on"
    fi
fi

# ── 3. Pre-toggle to Adwaita (only when the ColorScheme sweep will run) ────
active=$(gsettings get org.gnome.desktop.interface icon-theme | tr -d "'") || {
    echo "grad_icon: cannot read the current icon theme" >&2
    exit 1
}
if [[ "$need_sweep" == "1" ]]; then
    # Arm the EXIT trap before changing the setting, so even a partially
    # successful gsettings failure attempts to restore the previous theme.
    theme_switched=1
    if ! gsettings set org.gnome.desktop.interface icon-theme Adwaita; then
        echo "grad_icon: cannot switch temporarily to Adwaita" >&2
        exit 1
    fi
fi

# ── 4. ColorScheme sweep — places (folders) ─────────────────────────────────
places_dir="$mono_theme/places"
if [[ "$need_sweep" == "1" && -d $places_dir ]]; then
    psample=$(find "$places_dir" -path '*/places/*.svg' -print -quit)
    if [[ -n "$psample" ]]; then
        p_old_hex=$(grep -ozP 'ColorScheme-Highlight\s*\{\s*color:\s*\K#[0-9a-fA-F]+' "$psample" | tr '\0' '\n' | head -1)
        pe_bg=$(find "$places_dir/scalable" "$places_dir/symbolic" -path '*/places/*.svg' -print -quit 2>/dev/null)
        if [[ -n "$pe_bg" ]]; then
            p_old_on=$(grep -ozP 'ColorScheme-Background\s*\{\s*color:\s*\K#[0-9a-fA-F]+' "$pe_bg" | tr '\0' '\n' | head -1)
        fi
        # Places diverge from apps? Fix first.
        if [[ -n "$p_old_hex" && "$p_old_hex" != "$old_hex" && "$p_old_hex" != "$target_hex" ]]; then
            rg -0 -l -F "$p_old_hex" "$places_dir" -g '*.svg' 2>/dev/null \
                | xargs -r -0 -P 6 sed -i "s/$p_old_hex/$target_hex/gI"
        fi
        # Folder emblem self-heal.
        if [[ -n "$p_old_on" && "$p_old_on" != "$on_primary_hex" ]]; then
            rg -0 -l -F "color:$p_old_on" "$places_dir" -g '*.svg' 2>/dev/null \
                | xargs -r -0 -P "$(nproc)" sed -i "s/color:$p_old_on/color:$on_primary_hex/gI"
        fi
    fi
fi

# ── 5. ColorScheme sweep — apps ─────────────────────────────────────────────
if [[ "$need_sweep" == "1" ]]; then
    if [[ -n "$old_hex" && "$old_hex" == "#"?????? ]]; then
        rg -0 -l -F "$old_hex" "$mono_theme/apps" "$places_dir" -g '*.svg' 2>/dev/null \
            | xargs -r -0 -P 6 sed -i "s/$old_hex/$target_hex/gI"
    fi
    # Flat app glyphs track the primary accent (sweep above), not on_primary:
    # every app icon's main color is the accent. on_primary is only kept for
    # contrast details — folder emblems (places sweep above) and duotone
    # ramp dark ends — so there is deliberately no on_primary sweep for apps.
fi

# ── 6. Regenerate the duotone app icons from the repo's own sources ────────
# The ramps are re-derived from the color art vendored in $repo/sources/ (part
# of this git repo — no external Papirus fetch needed). Using the S-curve +
# autoscale path reproduces the exact tonal sculpture that was originally
# approved, and is idempotent: re-running with the same accent yields the same
# file, so repeated matugen runs never darken or collapse the ramps.
#
# Batching: all 61 icons go through ONE python interpretizer call (--jobs),
# which turns ~4s of interpreter startups into ~0.4s. When the accent on disk
# already equals the target AND the emblem matches, the duotone set is already
# hardened to the current accent — skip regeneration entirely.
generator="$repo/mono-icons.py"
sources_dir="$repo/sources"
target_apps="$mono_theme/apps/scalable"

duotone_icons=(
    org.gnome.Calculator
    org.gnome.Nautilus
    kitty
    firefox
    gnome-control-center
    org.gnome.Terminal
    libreoffice-calc
    telegram
    spotify-client
    org.gnome.Weather
    com.google.Chrome
    zen-browser
    firefox-nightly
    dev.zed.Zed
    brave-origin-nightly
    dev.boxxy.BoxxyTerminal
    io.github.giantpinkrobots.varia
    nekobox
    wechat
    qbittorrent
    vlc
    org.gnome.Software
    org.gnome.SystemMonitor
    org.gnome.Maps
    org.gnome.Loupe
    org.gnome.Papers
    org.gnome.TextEditor
    org.gnome.Snapshot
    org.gnome.Screenshot
    org.gnome.Meld
    org.gnome.SimpleScan
    com.mattjakeman.ExtensionManager
    com.belmoussaoui.Obfuscate
    gparted
    io.bassi.Amberol
    io.github.SakibShahariar.MediaGrab
    io.github.SakibShahariar.Viloja
    io.github.sakibshahariar.Faultline
    io.github.sakibshahariar.RpmDrop
    libreoffice-writer
    org.gnome.Calendar
    org.gnome.DiskUtility
    org.gnome.clocks
    org.gtk.Demo4
    org.gnome.tweaks
    mpv
    org.gnome.Boxes
    org.gnome.baobab
    org.gnome.Settings
    org.gnome.Extensions
    libreoffice-impress
    btop
    org.gnome.Logs
    org.gnome.font-viewer
    org.gnome.Connections
    org.gnome.Characters
    org.gnome.Yelp
    org.gnome.Shell.Extensions
    libreoffice-base
    libreoffice-draw
    libreoffice-math
    libreoffice-startcenter
    qemu
    preferences-system
    balena-etcher
    ca.desrt.dconf-editor
    helium
    ibus-setup-hangul
    org.fedoraproject.MediaWriter
    com.github.rafostar.Clapper
    ABDownloadManager
    actions-for-nautilus-configurator
    chatgpt
    gnome-color-manager
    ibus
    ibus-anthy
    ibus-setup
    ibus-typing-booster
    material-screensaver
    orca
    org.freedesktop.IBus.Chewing.Setup
    org.freedesktop.MalcontentControl
    org.gnome.BrowserConnector
    org.gnome.Evolution-alarm-notify
    org.gnome.Tecla
    rygel
    gimp
    krita
    transmission
    freetube
    darktable
    gcolor3
    qalculate
    kdenlive
    obsidian
    audacity
    android-studio
    arduino
    blender
    discord
    opera
    slack
    steam
    vivaldi
    vscode
    eclipse
    pycharm
    thunderbird
    lutris
    rawtherapee
    tenacity
    virtualbox
    inkscape
    flameshot
    digikam
    monero
    freecad
    jadx
    wesnoth
    warzone2100
    burpsuite
    appcode
    dataspell
    rubymine
    kakoune
    min
    qutebrowser
    ristretto
    apktool
    aircrack-ng
    intellij-idea
    gnome-chess
    helix
    deluge
    code-oss
    github-desktop
    metasploit
    nmap
    keepassxc
    bitwarden
    gitkraken
    xonotic
    scummvm
    sweethome3d
    godot
    bloomee
    com.github.tchx84.Flatseal
    dialog-password
    io.github.kolunmi.Bazaar
    it.mijorus.gearlever
    kwalletmanager
    utilities-terminal
    kate
    org.gnome.eog
    org.localsend.localsend_app
    org.kde.optiimage
    io.github.SakibShahariar.CoprHub
    brave
    dev.sakib.Wallmat
)

if [[ "$need_sweep" == "1" ]]; then
    jobs_file="$(mktemp)" || {
        echo "grad_icon: cannot create temporary jobs file" >&2
        exit 1
    }
    for icon in "${duotone_icons[@]}"; do
        src="$sources_dir/$icon.svg"
        [[ -f "$src" ]] || continue
        # Per-icon ramp tweaks (mostly tone floors / inverse ramps decided by eye),
        # written in --jobs flag syntax (whitespace-separated per source line).
        case "$icon" in
            com.mattjakeman.ExtensionManager) flags="min-t 0.35 max-t 0.92";;
            org.gnome.Nautilus)                flags="piecewise 0.0:0.15,0.5:0.50,1.0:0.92";;
            io.github.SakibShahariar.CoprHub)  flags="min-t 0.35 max-t 0.92";;
            kitty)                           flags="piecewise 0.0:0.15,0.5:0.50,1.0:0.92";;
            org.gnome.Maps)                  flags="min-t 0.35 max-t 0.92";;
            org.gnome.Papers)                flags="min-t 0.30";;
            vlc)                             flags="min-t 0.30";;
            gparted)                         flags="min-t 0.35 max-t 0.92";;
            libreoffice-impress)             flags="min-t 0.30";;
            libreoffice-calc)                flags="min-t 0.30";;
            org.gnome.TextEditor)            flags="min-t 0.35 max-t 0.92";;
            libreoffice-writer)              flags="min-t 0.25";;
            org.gnome.Weather)               flags="min-t 0.35 linear";;
            org.gnome.tweaks)                flags="min-t 0.10 max-t 0.85";;
            org.gnome.Boxes)                 flags="invert min-t 0.15 max-t 0.95";;
            org.gnome.Settings)              flags="piecewise 0.6:0.3,0.65:0.45,0.75:0.6,0.86:0.75,1.0:0.95";;
            mpv)                             flags="piecewise 0.0:0.15,0.5:0.50,1.0:0.92";;
            btop)                            flags="piecewise 0.0:0.15,0.5:0.50,1.0:0.92";;
            bloomee)                         flags="piecewise 0.31:0.12,0.51:0.55,0.86:0.95";;
            org.gnome.Terminal)              flags="piecewise 0.0:0.15,0.5:0.50,1.0:0.92";;
            dev.zed.Zed)                     flags="piecewise 0.0:0.15,0.5:0.50,1.0:0.92";;
            org.gnome.Screenshot)            flags="min-t 0.40";;
            qbittorrent)                     flags="invert min-t 0.15 max-t 0.95";;
            gnome-control-center)            flags="invert min-t 0.15 max-t 0.95";;
            io.bassi.Amberol)                flags="min-t 0.35 linear";;
            org.gnome.Meld)                  flags="piecewise 0.48:0.25,0.65:0.75,1.0:0.95";;
            brave-origin-nightly)            flags="min-t 0.35 max-t 0.92";;
            org.gnome.font-viewer)           flags="min-t 0.35 max-t 0.92";;
            org.gnome.Connections)           flags="min-t 0.35 max-t 0.92";;
org.gnome.Logs)                  flags="min-t 0.10 max-t 0.85";;
org.gnome.Characters)            flags="max-t 0.82";;
            libreoffice-base)                flags="min-t 0.35 max-t 0.92";;
            libreoffice-draw)                flags="min-t 0.35 max-t 0.92";;
            libreoffice-startcenter)         flags="min-t 0.10 max-t 0.85";;
            qemu)                            flags="min-t 0.35 max-t 0.92";;
            preferences-system)              flags="invert min-t 0.15 max-t 0.95";;
            ca.desrt.dconf-editor)           flags="max-t 0.82";;
            helium)                          flags="min-t 0.35 max-t 0.92";;
            com.github.rafostar.Clapper)     flags="invert min-t 0.15 max-t 0.95";;
            org.gnome.Yelp)                  flags="invert min-t 0.15 max-t 0.95";;
            com.google.Chrome)               flags="min-t 0.30";;
            firefox)                         flags="min-t 0.30";;
            firefox-nightly)                 flags="min-t 0.30";;
            ibus-setup-hangul)               flags="min-t 0.35 max-t 0.92";;
            org.gnome.DiskUtility)           flags="min-t 0.10 max-t 0.85";;
            ABDownloadManager)               flags="min-t 0.35 max-t 0.92";;
            actions-for-nautilus-configurator) flags="min-t 0.35 max-t 0.92";;
            chatgpt)                         flags="min-t 0.35 max-t 0.92";;
            gnome-color-manager)             flags="piecewise 0.08:0.05,0.3:0.3,0.5:0.6,0.72:0.85,1.0:0.95";;
            ibus)                            flags="invert min-t 0.15 max-t 0.95";;
            ibus-anthy)                      flags="invert min-t 0.15 max-t 0.95";;
            ibus-setup)                      flags="invert min-t 0.15 max-t 0.95";;
            ibus-typing-booster)             flags="piecewise 0.08:0.05,0.3:0.3,0.5:0.6,0.72:0.85,1.0:0.95";;
            material-screensaver)            flags="invert min-t 0.15 max-t 0.95";;
            orca)                            flags="invert min-t 0.15 max-t 0.95";;
            org.freedesktop.IBus.Chewing.Setup) flags="invert min-t 0.15 max-t 0.95";;
            org.freedesktop.MalcontentControl) flags="max-t 0.82";;
            org.gnome.BrowserConnector)      flags="min-t 0.35 max-t 0.92";;
            org.gnome.Evolution-alarm-notify) flags="max-t 0.82";;
            org.gnome.Tecla)                 flags="min-t 0.35 max-t 0.92";;
            rygel)                           flags="invert min-t 0.15 max-t 0.95";;
            gimp)                            flags="min-t 0.35 max-t 0.92";;
            darktable)                       flags="min-t 0.35 max-t 0.92";;
            gcolor3)                         flags="min-t 0.35 max-t 0.92";;
            krita)                           flags="max-t 0.82";;
            transmission)                    flags="max-t 0.82";;
            freetube)                        flags="max-t 0.82";;
            qalculate)                       flags="min-t 0.35 max-t 0.92";;
            kdenlive)                        flags="min-t 0.35 max-t 0.92";;
            obsidian)                        flags="min-t 0.35 max-t 0.92";;
            audacity)                        flags="min-t 0.35 max-t 0.92";;
            android-studio)                  flags="min-t 0.35 max-t 0.92";;
            vscode)                          flags="min-t 0.35 max-t 0.92";;
            arduino)                          flags="max-t 0.82";;
            blender)                          flags="piecewise 0.5:0.15,0.55:0.3,0.7:0.5,0.8:0.65,0.9:0.85,1.0:0.95";;
            slack)                           flags="min-t 0.10 max-t 0.85";;
            opera)                           flags="piecewise 0.2:0.3,0.28:0.45,0.35:0.6,0.55:0.75,1.0:0.92";;
            vivaldi)                          flags="piecewise 0.3:0.15,0.33:0.35,0.5:0.55,0.6:0.7,0.85:0.9,1.0:0.95";;
            discord)                          flags="invert min-t 0.15 max-t 0.95";;
            steam)                          flags="piecewise 0.03:0.1,0.3:0.35,0.5:0.55,0.7:0.7,0.85:0.88,1.0:0.95";;
            flameshot)                          flags="min-t 0.35 max-t 0.92";;
            inkscape)                          flags="min-t 0.35 max-t 0.92";;
            eclipse)                          flags="invert min-t 0.15 max-t 0.95";;
            pycharm)                          flags="invert min-t 0.15 max-t 0.95";;
            virtualbox)                          flags="min-t 0.35 max-t 0.92";;
            digikam)                          flags="min-t 0.35 max-t 0.92";;
            thunderbird)                          flags="min-t 0.35 max-t 0.92";;
            lutris)                          flags="max-t 0.82";;
            tenacity)                          flags="piecewise 0.05:0.1,0.3:0.3,0.5:0.5,0.7:0.68,0.9:0.85,1.0:0.92";;
            rawtherapee)                          flags="max-t 0.82";;
            monero)                          flags="max-t 0.82";;
            freecad)                          flags="invert min-t 0.15 max-t 0.95";;
            jadx)                          flags="min-t 0.35 max-t 0.92";;
            wesnoth)                          flags="min-t 0.35 max-t 0.92";;
            warzone2100)                          flags="min-t 0.35 max-t 0.92";;
            burpsuite)                          flags="min-t 0.35 max-t 0.92";;
            appcode)                          flags="piecewise 0.15:0.15,0.3:0.35,0.45:0.55,0.6:0.7,0.8:0.85,1.0:0.93";;
            dataspell)                          flags="piecewise 0.15:0.15,0.3:0.35,0.45:0.55,0.6:0.7,0.8:0.85,1.0:0.93";;
            rubymine)                          flags="piecewise 0.15:0.15,0.3:0.35,0.45:0.55,0.6:0.7,0.8:0.85,1.0:0.93";;
            kakoune)                          flags="min-t 0.35 max-t 0.92";;
            min)                          flags="min-t 0.35 max-t 0.92";;
            qutebrowser)                          flags="piecewise 0.15:0.15,0.3:0.35,0.45:0.55,0.6:0.7,0.8:0.85,1.0:0.93";;
            ristretto)                          flags="min-t 0.35 max-t 0.92";;
            apktool)                          flags="min-t 0.35";;
            aircrack-ng)                          flags="min-t 0.35 max-t 0.92";;
            intellij-idea)                          flags="min-t 0.35 max-t 0.92";;
            gnome-chess)                          flags="piecewise 0.15:0.15,0.3:0.35,0.45:0.55,0.6:0.7,0.8:0.85,1.0:0.93";;
            helix)                          flags="min-t 0.35 max-t 0.92";;
            deluge)                          flags="min-t 0.35 max-t 0.92";;
            code-oss)                          flags="min-t 0.35 max-t 0.92";;
            github-desktop)                          flags="min-t 0.35 max-t 0.92";;
            metasploit)                          flags="min-t 0.35 max-t 0.92";;
            nmap)                          flags="min-t 0.35 max-t 0.92";;
            keepassxc)                          flags="min-t 0.35 max-t 0.92";;
            bitwarden)                          flags="min-t 0.35 max-t 0.92";;
            gitkraken)                          flags="min-t 0.35 max-t 0.92";;
            xonotic)                          flags="min-t 0.35 max-t 0.92";;
            scummvm)                          flags="min-t 0.35 max-t 0.92";;
            sweethome3d)                          flags="piecewise 0.0:0.92,0.5:0.55,1.0:0.15";;
            godot)                          flags="min-t 0.35 max-t 0.92";;
            it.mijorus.gearlever)          flags="piecewise 0.30:0.15,0.55:0.45,0.85:0.95";;
            com.belmoussaoui.Obfuscate) flags="piecewise 0.0:0.15,0.5:0.50,1.0:0.92";;
            org.gnome.baobab)    flags="max-t 0.82";;
            libreoffice-math)    flags="min-t 0.35 max-t 0.92";;
            utilities-terminal)  flags="min-t 0.35 max-t 0.92";;
            dev.sakib.Wallmat)   flags="min-t 0.35 max-t 0.92";;
            org.kde.optiimage)   flags="min-t 0.35 max-t 0.92";;
            nekobox)             flags="min-t 0.35 max-t 0.92";;
            dev.boxxy.BoxxyTerminal)flags="piecewise 0.0:0.15,0.5:0.50,1.0:0.92";;
            org.fedoraproject.MediaWriter)flags="min-t 0.35 max-t 0.92";;
            dialog-password)     flags="min-t 0.35 max-t 0.92";;
            *)                               flags="";;
        esac
        printf '%s\t%s\n' "$src" "$flags" >> "$jobs_file"
    done
    if ! python3 "$generator" --dark "$on_primary_hex" --light "$target_hex" --radius 0.5 \
        --min-t 0.25 --force --autoscale --outdir "$target_apps" --jobs "$jobs_file"; then
        rm -f -- "$target_apps/"*.mono.svg
        echo "grad_icon: duotone icon generation failed; state was not updated" >&2
        exit 1
    fi
    rm -f -- "$jobs_file"
    jobs_file=""
    # mono-icons.py outputs <name>.mono.svg — rename to the canonical icon name.
    for src in "$target_apps/"*.mono.svg; do
        [[ -f "$src" ]] || continue
        if ! mv -f -- "$src" "${src%.mono.svg}.svg"; then
            echo "grad_icon: failed to install generated icon $src" >&2
            exit 1
        fi
    done
fi

# ── 7. Rebuild icon cache, then atomically record successful state ───────────
if ! gtk-update-icon-cache -f -t "$mono_theme"; then
    echo "grad_icon: failed to rebuild icon cache; state was not updated" >&2
    exit 1
fi
mkdir -p -- "$(dirname -- "$state")" || {
    echo "grad_icon: cannot create state directory" >&2
    exit 1
}
state_tmp=$(mktemp "${state}.tmp.XXXXXX") || {
    echo "grad_icon: cannot create temporary state file" >&2
    exit 1
}
if ! printf '%s\n%s\n' "$target_hex" "$on_primary_hex" > "$state_tmp"; then
    echo "grad_icon: cannot write temporary state file" >&2
    exit 1
fi
if ! mv -f -- "$state_tmp" "$state"; then
    echo "grad_icon: cannot commit state file" >&2
    exit 1
fi
state_tmp=""