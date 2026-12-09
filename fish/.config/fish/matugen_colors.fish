# Matugen Generated Colors for Fish Shell
set -g matugen_primary '#ffb4ac'
set -g matugen_on_primary '#690007'
set -g matugen_surface '#1e100e'
set -g matugen_on_surface '#f9dcd9'
set -g matugen_error '#ffb4ab'
set -g matugen_tertiary '#fbb982'
set -g matugen_outline '#a38b88'

# Apply colors to Fish core syntax highlighting
set -g fish_color_normal $matugen_on_surface
set -g fish_color_command $matugen_primary --bold
set -g fish_color_keyword $matugen_primary
set -g fish_color_quote $matugen_tertiary
set -g fish_color_redirection $matugen_on_surface
set -g fish_color_end $matugen_on_surface
set -g fish_color_error $matugen_error
set -g fish_color_param $matugen_on_surface
set -g fish_color_comment $matugen_outline --italics
set -g fish_color_selection $matugen_on_primary --background=$matugen_primary
set -g fish_color_search_match $matugen_on_primary --background=$matugen_primary
set -g fish_color_operator $matugen_primary
set -g fish_color_escape $matugen_primary
set -g fish_color_autosuggestion $matugen_outline

# Pager colors (tab completion menus)
set -g fish_pager_color_progress $matugen_primary
set -g fish_pager_color_prefix $matugen_primary --bold
set -g fish_pager_color_completion $matugen_on_surface
set -g fish_pager_color_description $matugen_on_surface
set -g fish_pager_color_selected_background $matugen_primary
set -g fish_pager_color_selected_prefix $matugen_on_primary
set -g fish_pager_color_selected_completion $matugen_on_primary
set -g fish_pager_color_selected_description $matugen_on_primary
