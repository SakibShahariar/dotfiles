# Zen theme visual checklist

Work top to bottom in a running Zen window. Tick each item when it
matches the current palette (no stock blue/grey/white leftovers).
Restart Zen once before starting (nested `mods/` changes and the
hot-reload nested-watching pref apply at startup), then Ctrl+Shift+F5
to force a hot reload.

## Toolbar and urlbar

- [ ] Toolbar icons (back, forward, reload, home, extensions, downloads,
      menu) render in `primary`
- [ ] Urlbar field background, hover and focus states; focus border in
      `primary`
- [ ] Typed/selected text in urlbar: selection highlight `primary` bg +
      `on_primary` text
- [ ] Search-mode / label chip in urlbar: `primary` bg + `on_primary` text
- [ ] Urlbar dropdown: row hover, selected row (`on_primary` on
      `primary`), selected-row favicon transparent, result menu button

## Tabs and sidebar

- [ ] Tab hover, selected tab (bg, text in `primary`, close button)
- [ ] Container tabs: indicator line and gradient tint
- [ ] Closed-tab close button fades in on hover/selected only
- [ ] Sidebar trees (bookmarks/history): hover and selected rows,
      selected text `on_primary`
- [ ] Sidebar foot: all icons in `primary`, including downloads tray
- [ ] Sidebar foot downloads button: no misaligned animation sprite
      (tray + progress ring only)
- [ ] Library button: sprite glyph in `primary` (centred, stock size)
- [ ] Library download badge (active/recent download): dark disc
      (`primary`/`on_primary` mix), `primary` arrow + progress ring;
      absent when there is no recent download
- [ ] Library panel opened: search icon undimmed, download list badges
- [ ] Workspaces button background; workspace switcher rows
- [ ] Synced-tab / tab-list placeholder favicons (globe) follow row
      text colour, not black
- [ ] Favicon-less tabs in the sidebar: `file://` tabs show the
      document icon, about:/loading tabs show the globe (needs the
      `file-tab-placeholder` Sine JS mod enabled + Zen restart);
      about pages with registered icons (Settings gear etc.) show
      their own icon

## Menus, panels and popups

- [ ] Context menu: hover, active, expanded, focused states
      (`on_primary` on `primary`), incl. after pressing Esc
- [ ] Menu icons and chevrons coloured in every state (incl. CMI icons)
- [ ] App menu / downloads panel / extensions panel: headers, footers,
      primary (download/open) buttons, progress bars in `primary`
- [ ] Tooltips (hover a toolbar button): bg, text, border
- [ ] Edit Bookmark popup fields and buttons
- [ ] Site-data popup (click padlock/site info): header tabs, security
      icon, actions, new-addon button
- [ ] Permission/Boost popups: icons and boost editor button
- [ ] Confirmation hint (e.g. bookmark added): `primary` toast style
- [ ] Status panel (hover a link, bottom-left): bg, text, `primary`
      border at 35%

## Find bar

- [ ] Find bar container background and shadow
- [ ] Textbox: bg, text, placeholder legibility
- [ ] Textbox focused: thin `primary` ring visible on all four sides
      (fixed 2026-12-13 — no side-bracket-only clipping)
- [ ] Match count pill (`10 of 76 matches`): `primary_container` bg +
      `on_primary_container` text
- [ ] Prev/next/close buttons: hover (`primary`) and active states
- [ ] Not-found state: error-tinted textbox

## Glance, little window and split view

- [ ] Glance (open link in glance): browser area bg, hover background
- [ ] Little window: "Open in Space" chip — surface bg, `primary`
      chevron + "Space", secondary "Open in", `primary_container`
      Ctrl+O chip (fixed 2026-12-13 — no navy `#050627`)
- [ ] Glance close button colour (check against palette)
- [ ] Little-window intro/toast text readable on `primary`
- [ ] Split view: fake browser bg, tab separator
- [ ] Compact mode: toolbar bg/acrylic/outline when hiding toolbar

## Zen Settings window and Zenux

- [ ] Settings window: bg, sidebar, cards, separators, text/muted text
- [ ] Primary buttons, selected category (`primary` + `on_primary`)
- [ ] Toggles: off state visible, pressed state `primary` knob track
- [ ] Setting rows: custom checkboxes visible unchecked; number
      inputs without stock spinner arrows
- [ ] Zenux panel: bg/surface/hover/active, borders, text/muted/faint
- [ ] Zenux settings tabs: Commands tab terminal icon is an outline
      glyph (not a filled blob); section chevrons visible in
      `primary`; section reset icon + label coloured
- [ ] Zenux primary button; library search icon full opacity

## Picture-in-picture

- [ ] Player background (`surface`, not pure black)
- [ ] Control buttons: idle icons, hover fill in `primary`
      (play/pause, fullscreen, close, unpip, minimize)
- [ ] Close/unpip/minimize button backgrounds on hover/focus
- [ ] Scrubber: track, progress and thumb in `primary`, thick and
      clearly visible; volume slider same
- [ ] Playback-rate preset buttons; timestamp text tabular/aligned
- [ ] PiP tooltips (hover controls): themed bg/text

## Welcome / first-run surfaces

- [ ] Welcome page: sidebar/content/surface/tile backgrounds, border,
      secondary text, accent, start button text (`on_primary`)
- [ ] Folders: folder tab labels and secondary labels

## About / content pages (userContent)

- [ ] `about:preferences`, `about:addons`, `about:config`: page bg,
      boxes/cards with visible borders, inputs
- [ ] Buttons: default/hover/active, ghost, primary (`primary` bg +
      `on_primary` text), menu buttons
- [ ] Checkboxes and radios: custom rebuild — unchecked state clearly
      visible, checked/ticked states themed
- [ ] Toggles on content pages (incl. `moz-toggle` parts)
- [ ] Info / warning / critical banners: palette-derived colours
- [ ] Scrollbars on content pages: `surface_container_highest` thumb
- [ ] Links, selection colour, search/highlight styling
- [ ] New Tab / Home (`about:home`): background, tiles, search field
- [ ] Firefox View: panel colours (search magnifier exception below)
- [ ] Reader View dark: page bg and text

## Live palette change test

- [ ] Change wallpaper, run Matugen, wait for regeneration
- [ ] Spot-check 3 surfaces (toolbar icon, selected tab, matches pill)
      follow the new `primary`
- [ ] Check softened text (65% mix) still reads softer than pure
      `on_background`, secondary text proportionally dimmer

## Known limitations (do not chase)

- [ ] Firefox View search magnifier: stock 12px `#939393` shadow-DOM
      SVG, no `::part` exposed — renders correctly but cannot be
      recoloured from user CSS (verified headless)
- [ ] `about:credits`, `about:debugging`, `about:cache` (DevTools
      pages): intentionally not themed
- [ ] Print preview and PDF viewer: not themed yet (deferred)

## Upstream PR

- [ ] PR #183 (InioX/matugen-themes, branch
      `zen-template-variable-map`) matches template changes above;
      local-only layout mods are intentionally not in the PR
