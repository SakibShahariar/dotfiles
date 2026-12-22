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

# Sync cursor/gtk/icon/shell themes to the greeter once per theme change.
# This replaces cursor-watch.path, which fired on every single dconf write
# (a burst of theme writes ran it dozens of times); systemd coalesces starts
# while the oneshot is active, so a burst yields at most one extra (no-op)
# run thanks to the script's up-to-date checks.
systemctl --user start --no-block cursor-watch.service 2>/dev/null || true

# Reload the merged stylesheet in the shell.
#
# The user-theme extension reloads the theme whenever its `name` setting
# changes: extension.js -> Main.loadTheme() -> a fresh St.Theme that re-reads
# gnome-shell.css from disk. A plain dconf write is delivered to the shell
# immediately, so this is one write and no waiting: no D-Bus round trip to the
# extension manager, no disable/enable cycle, no sleep/polling.
#
# Writing the same name twice is not a change, so alternate between two names
# that resolve to the same stylesheet (the alternate theme is a symlink). That
# makes every run a real value change without flashing the default theme, and
# never re-runs enable() (each re-enable leaked another changed::name handler).
# A running file-watcher extension reloads the theme as soon as the merge
# above rewrites gnome-shell.css; toggling the theme name as well would only
# parse the same stylesheet twice.
WATCHER_MARKER="${XDG_RUNTIME_DIR:-/run/user/$(id -u)}/material-theme-watch.active"
if [ -f "$WATCHER_MARKER" ]; then
    exit 0
fi

KEY=/org/gnome/shell/extensions/user-theme/name
EXT='user-theme@gnome-shell-extensions.gcampax.github.com'

# Skip when the extension is not enabled: there is no theme to reload, and we
# must not silently enable it for the user.
enabled=$(gsettings get org.gnome.shell enabled-extensions 2>/dev/null || true)
case "$enabled" in
    *"$EXT"*) ;;
    *) exit 0 ;;
esac

current=$(dconf read "$KEY" 2>/dev/null || true)

# Only touch the setting while one of our two names is active; never switch
# away from a theme the user picked manually.
case "$current" in
    "'Material-Gnome'") next='Material-Gnome-alt' ;;
    "'Material-Gnome-alt'") next='Material-Gnome' ;;
    *) exit 0 ;;
esac

# Alternate theme name: same gnome-shell.css through a directory symlink.
if [ "$next" = 'Material-Gnome-alt' ] && [ ! -e "$HOME/.themes/Material-Gnome-alt" ]; then
    ln -s Material-Gnome "$HOME/.themes/Material-Gnome-alt" || exit 0
fi

dconf write "$KEY" "'$next'"
