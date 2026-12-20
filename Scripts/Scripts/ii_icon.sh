#!/usr/bin/env bash
set -uo pipefail

# Re-render ii-icon-pack from its source checkout with the current Matugen
# palette.
#
# Unlike the Material-Grad sweep in grad_icon.sh, this does not patch the
# installed SVGs in place: iipack.py regenerates the whole theme from source in
# a few seconds, so there is no state file to go stale and a partial run can
# never lock in a wrong color. iipack also rebuilds the icon cache itself.
#
# The shape is deliberately not passed: iipack keeps whatever shape was
# installed last, so reshaping stays a manual choice.

colors_file=~/.config/matugen/matugen-colors.css
src="${XDG_DATA_HOME:-$HOME/.local/share}/ii-icon-pack"
iipack="$src/scripts/iipack.py"

[[ -f $colors_file && -f $iipack ]] || exit 0

colors_css=$(<"$colors_file")

# Same roles ii's own recolor_icons.py maps the pack to: the plate container
# is primary_container, the foreground silhouette on_primary_container.
hex_of() {
    local name="$1"
    if [[ $colors_css =~ --$name:[[:space:]]*\#([0-9a-fA-F]{6}) ]]; then
        printf '#%s' "${BASH_REMATCH[1]}"
    fi
}

plate=$(hex_of primary_container)
glyph=$(hex_of on_primary_container)
# Older/partial palettes may lack the container pair; fall back to primary.
[[ -n $plate ]] || plate=$(hex_of primary)
[[ -n $glyph ]] || glyph=$(hex_of on_primary)
[[ -n $plate && -n $glyph ]] || exit 1

# Wallpaper changes can overlap; serialize renders so the theme is never
# swapped while another render is writing it, and the newest palette wins.
exec 9>"$src/.render.lock"
flock -w 60 9 || exit 0

exec python3 "$iipack" install --plate-color "$plate" --glyph-color "$glyph"
