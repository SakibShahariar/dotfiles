#!/usr/bin/env bash
set -euo pipefail

# Merge the generated base stylesheet with the selected layout. @import was
# tried and dropped: imported stylesheets don't inherit extension priority
# (GNOME Shell issue #9415), so some rules stopped applying. The merge costs
# ~6ms and keeps all rules directly loaded in the right cascade order.
T="$HOME/.themes/Material-Gnome/gnome-shell"
if [ ! -f "$T/gnome-shell-stub.css" ] || [ ! -f "$T/layouts/active-layout.css" ]; then
    echo "❌ CRITICAL: base or active layout missing" >&2
    exit 1
fi
{
    cat "$T/gnome-shell-stub.css"
    printf '\n'
    printf '\n'
    cat "$T/layouts/active-layout.css"
} > "$T/gnome-shell.css"

# Reload the merged stylesheet in the shell. Primary: toggle the
# user-theme extension off/on (clean single reload). Fallback: toggle
# its theme-name setting via dconf (unload to default, then restore).
# The fallback exists because while the matugen pipeline saturates the
# shell, `gnome-extensions` D-Bus calls can block for minutes and return
# nothing; every CLI call here is therefore bounded with `timeout`, and
# empty/failed answers fall through to the fallback instead of being
# trusted or retried until wedged. The fallback is state-based, so it
# lands whenever the shell next processes the setting change.
# Runs detached (setsid): a toggle cycle takes seconds on a busy shell
# and must survive the caller exiting.
reload_shell_theme() {
    local EXT='user-theme@gnome-shell-extensions.gcampax.github.com'
    local KEY=/org/gnome/shell/extensions/user-theme/name
    local state name
    name=$(dconf read "$KEY" 2>/dev/null || true)
    # Skip when the user has the extension disabled (local setting read).
    gsettings get org.gnome.shell enabled-extensions 2>/dev/null | grep -qF "'$EXT'" || return 0

    info_state() { timeout 8 gnome-extensions info "$EXT" 2>/dev/null | sed -n 's/^[[:space:]]*State:[[:space:]]*//p'; }
    # wait_state ACTIVE|NOTACTIVE: succeed only on a positively reported
    # state; empty answers (timeout/failure) never count as success.
    wait_state() {
        local want=$1 i
        for i in 1 2 3; do
            state=$(info_state)
            if [ "$want" = "ACTIVE" ] && [ "$state" = "ACTIVE" ]; then return 0; fi
            if [ "$want" = "NOTACTIVE" ] && [ -n "$state" ] && [ "$state" != "ACTIVE" ]; then return 0; fi
            sleep 1
        done
        return 1
    }

    # Primary: extension toggle, only trusted when the shell positively
    # reports both transitions (disable confirmed + ACTIVE confirmed
    # after enable means the theme was unloaded and reloaded). The entry
    # gate is a single bounded check: if the shell cannot answer within
    # 8s it is saturated, and the fallback below will handle the reload
    # sooner than retries would.
    state=$(info_state)
    if [ "$state" = "ACTIVE" ]; then
        timeout 15 gnome-extensions disable "$EXT" &>/dev/null || true
        if wait_state NOTACTIVE; then
            timeout 15 gnome-extensions enable "$EXT" &>/dev/null || true
            wait_state ACTIVE && return 0
        fi
    fi

    # Fallback: dconf theme-name toggle. Works whether or not the
    # primary path managed to disable the extension; the trailing
    # bounded enable covers the case where it did but could not
    # re-enable (extension then reads the restored name on load).
    if [ -n "$name" ]; then
        dconf write "$KEY" "''" >/dev/null 2>&1 || true
        sleep 2
        dconf write "$KEY" "$name" >/dev/null 2>&1 || true
    fi
    timeout 15 gnome-extensions enable "$EXT" &>/dev/null || true
}

if command -v gnome-extensions &> /dev/null && command -v dconf &> /dev/null; then
    export -f reload_shell_theme
    setsid bash -c reload_shell_theme >/dev/null 2>&1 < /dev/null &
fi
