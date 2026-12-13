# Zen browser flags (zen.*)

Sources: builtin defaults (`defaults/preferences/firefox.js`, Zen 1.26b), inline `get*Pref` defaults in Zen JS, and this profile's overrides. `Yours` = active profile (`xm5pwzyv.test`) value when overridden; `—` = builtin default in effect.

| # | Flag | Default | Yours | What it does |
|---|---|---|---|---|
| 1 | `zen.boosts.custom-fonts` | `false` | — | Let Boosts apply custom fonts to sites |
| 2 | `zen.boosts.disable-on-anonymous-content` | `true` | — | Don't apply Boosts on private/anonymous content |
| 3 | `zen.boosts.dissolve-on-zap` | `true` | — | Remove a site's Boost when it's zapped/reset |
| 4 | `zen.boosts.enabled` | `true` | — | Master switch for Zen Boosts site theming |
| 5 | `zen.boosts.invert-channel-floor` | `15` | — | Minimum inversion amount when generating Boost colours |
| 6 | `zen.browser-toolbar.enabled` | `true` | — | Show the Zen browser toolbar row |
| 7 | `zen.browser-toolbar.full-url` | `false` | — | Show full URL in browser toolbar instead of domain only |
| 8 | `zen.browser-toolbar.tint-from-page` | `true` | — | Tint browser toolbar colours from the current page |
| 9 | `zen.containers.create-default-identities` | `false` | — | Create default container identities on startup |
| 10 | `zen.ctrlTab.show-pending-tabs` | `false` | — | Include pending/unloaded tabs in Ctrl-Tab switcher |
| 11 | `zen.developer-mode.show-callout` | `true` | — | Show developer-mode entry callouts/prompts |
| 12 | `zen.developer-mode.unlocked` | `false` | **true** | Developer mode on (advanced options visible) |
| 13 | `zen.downloads.download-animation` | `true` | — | Animate downloads button when a download starts |
| 14 | `zen.downloads.download-animation-duration` | `1000` | — | Downloads button animation length in ms |
| 15 | `zen.downloads.icon-popup-position` | `0` | — | Position mode for the downloads icon popup animation |
| 16 | `zen.folders.max-subfolders` | `5` | — | Maximum folder nesting depth for tab folders |
| 17 | `zen.folders.owned-tabs-in-folder` | `false` | — | Opened-from-folder tabs stay owned by that folder |
| 18 | `zen.folders.search.enabled` | `true` | — | Enable search field for folders |
| 19 | `zen.folders.search.hover-delay` | `500` | — | Hover delay (ms) before folder search activates |
| 20 | `zen.glance.activation-modifiers` | `"shift"` | **"alt"** | Modifier keys held to open a link in Glance |
| 21 | `zen.glance.animation-duration` | `400` | — | Glance open/close animation length in ms |
| 22 | `zen.glance.deactivate-docshell-during-animation` | `false` | — | Deactivate the docshell while Glance animates (performance) |
| 23 | `zen.glance.enable-contextmenu-search` | `true` | — | Glance actions in the link context menu |
| 24 | `zen.glance.open-essential-external-links` | `true` | — | Open external links from essential tabs in Glance |
| 25 | `zen.haptic-feedback.enabled` | `true` | — | Haptic feedback for Zen gestures on supported trackpads |
| 26 | `zen.injections.match-urls` | `"https://zen-browser.app/*", locked` | — | URL patterns built-in Zen injections may run on (locked) |
| 27 | `zen.keyboard.global-shortcuts.enabled` | `false` | — | Enable system-wide Zen keyboard shortcuts |
| 28 | `zen.keyboard.shortcuts.override-page-shortcuts` | `true` | — | Zen shortcuts take precedence over page shortcuts |
| 29 | `zen.library.enabled` | `true` | — | Zen Library sidebar panel (downloads/history/media) |
| 30 | `zen.library.hidden-tabs` | `""` | — | Library tabs you hid (comma-separated) |
| 31 | `zen.library.history.closed-tabs` | `false` | — | Show closed tabs section in library history |
| 32 | `zen.library.last-tab` | `"history"` | **"downloads"** | Library tab opened by default (last used) |
| 33 | `zen.library.media.enabled` | `false` | **true** | Media files section inside the library |
| 34 | `zen.library.media.folders` | `"downloads,documents,pictures"` | — | Default folders scanned for library media |
| 35 | `zen.library.migrated-downloads-button` | `—` | **true** | Internal flag: downloads-button migration done |
| 36 | `zen.little-window.global-shortcut-notice-dismissed` | `false` | — | Little-window global-shortcut notice dismissed |
| 37 | `zen.little-window.intro-dismissed` | `—` | **true** | Little-window intro toast dismissed |
| 38 | `zen.little-window.link-activation-method` | `"accel+alt"` | — | Input method that opens links in a little window |
| 39 | `zen.little-window.urlbar-opens-new-window` | `true` | — | Clicking a little window's urlbar opens a full new window |
| 40 | `zen.live-folders.github.skip-new-pr-ui-check` | `false` | — | Skip GitHub new-PR UI change checks for live folders |
| 41 | `zen.live-folders.promotion.shown` | `false` | — | Live-folders promotion prompt already shown |
| 42 | `zen.mediacontrols.enabled` | `true` | — | Media controls card/toolbar in the sidebar |
| 43 | `zen.migration.bookmarks-as-pinned-folders` | `true` | — | Migrate bookmarks into pinned folders feature |
| 44 | `zen.migration.bookmarks-as-pinned-folders.max-tabs` | `250` | — | Cap on tabs migrated by that feature |
| 45 | `zen.mods.last-update` | `—` | **1794662655** | Timestamp of last mods update check (internal) |
| 46 | `zen.mods.milestone` | `—` | **"1.24.2b"** | Zen version milestone at last mods sync (internal) |
| 47 | `zen.mods.updated-value-observer` | `false` | **true** | Live-observe mod setting changes in the mods UI |
| 48 | `zen.pinned-tab-manager.close-shortcut-behavior` | `"reset-unload-switch"` | — | What the tab-close shortcut does to pinned tabs |
| 49 | `zen.pinned-tab-manager.debug` | `false` | — | Pinned tab manager debug logging |
| 50 | `zen.pinned-tab-manager.restore-pinned-tabs-to-pinned-url` | `false` | — | Restore pinned tabs to their pinned URL on session restore |
| 51 | `zen.pinned-tab-manager.wheel-close-if-pending` | `true` | — | Middle-click/wheel closes pending pinned tabs |
| 52 | `zen.session-store.backup-file` | `true` | — | Keep a sessionstore backup file |
| 53 | `zen.session-store.last-build-id` | `—` | **"20261210081844"** | Build id of the last session write (internal) |
| 54 | `zen.session-store.log` | `false` | — | Session store debug logging |
| 55 | `zen.session-store.log-tab-entries` | `false` | — | Log individual tab entries (verbose session logging) |
| 56 | `zen.session-store.restore-unsynced-windows` | `true` | — | Restore windows that weren't synced at shutdown |
| 57 | `zen.session-store.use-size-hints` | `true` | — | Use saved size hints when restoring windows/tabs |
| 58 | `zen.share.base-url` | `"https://share.zen-browser.app"` | — | Zen Share service URL |
| 59 | `zen.share.display-name` | `""` | — | Name attached to your shared links |
| 60 | `zen.share.dont-ask-before-sharing` | `false` | — | Skip the confirmation prompt before sharing |
| 61 | `zen.share.secret-key` | `""` | — | Zen Share API secret key (empty = unset) |
| 62 | `zen.spaces-sync.debug` | `false` | — | Spaces sync debug logging |
| 63 | `zen.spaces-sync.first-sync-animation-shown` | `—` | **true** | First-sync animation already shown (internal) |
| 64 | `zen.spaces-sync.normal-tabs` | `false` | — | Include normal tabs in spaces sync |
| 65 | `zen.spaces.lock.enabled` | `true` | — | Lock spaces after idle timeout |
| 66 | `zen.spaces.lock.idle-minutes` | `5` | — | Idle minutes before spaces lock |
| 67 | `zen.spaces.lock.settle-delay-ms` | `800` | — | Settle delay after the lock triggers |
| 68 | `zen.splitView.drag-over-split-delayMC` | `500` | — | Hover delay (ms) before drag-over splits |
| 69 | `zen.splitView.drag-over-split-threshold` | `40` | — | Edge width (px) that triggers drag-over split |
| 70 | `zen.splitView.enable-drag-over-split` | `true` | — | Drag a tab over another to split |
| 71 | `zen.splitView.enable-tab-click-split` | `true` | — | Click a tab while holding modifier to split |
| 72 | `zen.splitView.enable-tab-drop` | `true` | — | Drop a tab onto tab bar to split |
| 73 | `zen.splitView.link-activation-method` | `"alt"` | — | Modifier that opens links in split view |
| 74 | `zen.splitView.min-resize-width` | `10` | — | Minimum split pane width when resizing |
| 75 | `zen.splitView.rearrange-hover-size` | `24` | — | Hover target size for rearranging split panes |
| 76 | `zen.startup.smooth-scroll-in-tabs` | `true` | — | Smooth-scroll tabs into view at startup/restore |
| 77 | `zen.tabs.close-on-back-with-no-history` | `true` | — | Back with no history closes the tab instead |
| 78 | `zen.tabs.close-window-with-empty` | `true` | — | Close window when the last tab is gone |
| 79 | `zen.tabs.ctrl-tab.ignore-essential-tabs` | `false` | — | Skip essential tabs in Ctrl-Tab cycling |
| 80 | `zen.tabs.ctrl-tab.ignore-pending-tabs` | `false` | — | Skip pending tabs in Ctrl-Tab cycling |
| 81 | `zen.tabs.dnd-switch-space-delay` | `500` | — | Drag-and-drop space-switch delay in ms |
| 82 | `zen.tabs.essentials.max` | `12` | — | Maximum number of essential (pinned) tabs |
| 83 | `zen.tabs.folder-dragover-threshold-percent` | `20` | — | Drag-over folder-open threshold, percent of folder |
| 84 | `zen.tabs.open-pinned-in-new-tab` | `true` | — | Links from pinned tabs open in a new tab |
| 85 | `zen.tabs.rename-tabs` | `true` | — | Allow renaming tabs (double-click label) |
| 86 | `zen.tabs.select-recently-used-on-close` | `true` | — | Select most recently used tab after closing one |
| 87 | `zen.tabs.show-newtab-vertical` | `true` | **false** | Show (+) new-tab button in the vertical tab strip |
| 88 | `zen.tabs.vertical` | `true` | — | Vertical tab strip enabled (master switch) |
| 89 | `zen.tabs.vertical.right-side` | `false` | — | Vertical tab strip on the right side of the window |
| 90 | `zen.theme.accent-color` | `"AccentColor"` | — | Accent colour source (system AccentColor) |
| 91 | `zen.theme.acrylic-sidebar` | `false` | — | Acrylic/translucent sidebar background |
| 92 | `zen.theme.acrylic-urlbar` | `true` | — | Acrylic/translucent urlbar background |
| 93 | `zen.theme.border-radius` | `-1` | — | Global corner-radius override (-1 = theme default) |
| 94 | `zen.theme.content-element-separation` | `8` | — | Spacing between content elements in the UI |
| 95 | `zen.theme.dark-mode-bias` | `"0.3"` | — | How strongly dark mode skews generated theme colours |
| 96 | `zen.theme.disable-lightweight` | `true` | — | Disable lightweight (persona) themes |
| 97 | `zen.theme.essentials-favicon-bg` | `true` | — | Tinted background behind essential tab favicons |
| 98 | `zen.theme.essentials-unread-dot` | `false` | — | Unread dot on essential tabs |
| 99 | `zen.theme.gradient-legacy-version` | `1` | — | Legacy gradient-theme format version (internal) |
| 100 | `zen.theme.gradient.show-custom-colors` | `false` | — | Show custom colours in the gradient theme picker |
| 101 | `zen.theme.hide-tab-throbber` | `true` | — | Hide the tab loading spinner |
| 102 | `zen.theme.hide-unified-extensions-button` | `true` | — | Hide the unified extensions toolbar button |
| 103 | `zen.theme.styled-status-panel` | `false` | — | Style the link-hover status panel as a floating pill |
| 104 | `zen.theme.use-system-colors` | `false` | **true** | Use system/GTK colours for the Zen theme |
| 105 | `zen.themes.disable-all` | `false` | — | Disable all Zen themes/mods theming (kill switch) |
| 106 | `zen.ui.migration.compact-mode-button-added` | `—` | **true** | Internal: compact-mode button migration done |
| 107 | `zen.ui.migration.version` | `—` | **10** | Internal: UI migration schema version |
| 108 | `zen.updates.last-build-id` | `—` | **"20261210081844"** | Build id from last update check (internal) |
| 109 | `zen.updates.last-version` | `—` | **"1.26b"** | Zen version from last update check (internal) |
| 110 | `zen.updates.show-update-notification` | `true` | — | Notify when a Zen update is available |
| 111 | `zen.urlbar.behavior` | `"floating-on-type"` | — | Urlbar expansion behaviour (floating-on-type etc.) |
| 112 | `zen.urlbar.enable-overrides` | `false` | — | Allow urlbar behaviour overrides (advanced) |
| 113 | `zen.urlbar.hide-one-offs` | `true` | — | Hide one-off search-engine buttons in urlbar results |
| 114 | `zen.urlbar.open-on-startup` | `true` | — | Focus/open the urlbar at startup |
| 115 | `zen.urlbar.replace-newtab` | `true` | — | New-tab page replaces into the urlbar context |
| 116 | `zen.urlbar.show-contextual-id` | `false` | — | Show container/context label in the urlbar |
| 117 | `zen.urlbar.show-domain-only-in-sidebar` | `true` | — | Sidebar tabs show domain only |
| 118 | `zen.urlbar.show-pinned` | `true` | — | Show pinned tabs in urlbar suggestions |
| 119 | `zen.urlbar.show-pip-button` | `false` | — | Picture-in-picture button in the urlbar |
| 120 | `zen.urlbar.show-protections-icon` | `false` | — | Tracking-protection icon in the urlbar |
| 121 | `zen.urlbar.show-sponsored` | `false` | — | Sponsored suggestions in the urlbar |
| 122 | `zen.urlbar.single-toolbar-show-copy-url` | `true` | — | Copy-URL button in single-toolbar mode |
| 123 | `zen.urlbar.single-toolbar-show-zoom-button` | `false` | — | Zoom button in single-toolbar mode |
| 124 | `zen.urlbar.suggestions-learner` | `—` | **"{\"Browser:ReloadSkipCache\":-5,\"zen:extension-{61c7bb0d-21b3-4d14-a079-a0bb4d0f13ba}\":-1,\"Tools:Addons\":-3,\"cmd_zenOpenZenThemePicker\":-5,\"cmd_zenToggleLibrary\":-5,\"Tools:PrivateBrowsing\":-5,\"cmd_newNavigator\":-5,\"cmd_zenOpenSpaceRoutingSettings\":-5,\"zen:extension-mediagrab@github.com\":-2,\"Browser:PrevTab\":-1,\"Browser:Screenshot\":-1,\"zen:extension-sponsorBlocker@ajay.app\":-1,\"zen:extension-{b9db16a4-6edc-47ec-a1f4-b86292ed211d}\":-1}"** | Learned ranking weights for urlbar suggestions (internal) |
| 125 | `zen.urlbar.suggestions.quick-actions` | `true` | — | Quick actions (copy link etc.) in urlbar suggestions |
| 126 | `zen.urlbar.wait-to-clear` | `45000` | — | Ms the urlbar waits before clearing on blur/switch |
| 127 | `zen.view.borderless-fullscreen` | `true` | — | Fullscreen without borders/gaps |
| 128 | `zen.view.compact.animate-sidebar` | `true` | — | Animate sidebar expand/collapse in compact mode |
| 129 | `zen.view.compact.debug` | `false` | — | Compact mode debug logging |
| 130 | `zen.view.compact.enable-at-startup` | `false` | false | Start in compact mode every launch |
| 131 | `zen.view.compact.hide-tabbar` | `true` | — | Hide tab bar in compact mode |
| 132 | `zen.view.compact.hide-toolbar` | `false` | — | Hide toolbar in compact mode |
| 133 | `zen.view.compact.hover-hack-delay` | `0` | — | Delay (ms) for the compact hover workaround |
| 134 | `zen.view.compact.outside-window-edge-offset.horizontal` | `200` | — | Compact hover edge offset, horizontal px |
| 135 | `zen.view.compact.outside-window-edge-offset.vertical` | `100` | — | Compact hover edge offset, vertical px |
| 136 | `zen.view.compact.show-background-tab-toast` | `true` | — | Toast when a background tab finishes loading in compact mode |
| 137 | `zen.view.compact.show-sidebar-and-toolbar-on-hover` | `true` | — | Reveal sidebar+toolbar on hover in compact mode |
| 138 | `zen.view.compact.sidebar-keep-hover.duration` | `150` | — | How long (ms) sidebar stays open after hover leaves |
| 139 | `zen.view.compact.toolbar-flash-popup` | `false` | — | Flash popup when toolbar would appear in compact mode |
| 140 | `zen.view.compact.toolbar-flash-popup.duration` | `800` | — | Flash popup duration in ms |
| 141 | `zen.view.compact.toolbar-hide-after-hover.duration` | `1000` | — | Toolbar auto-hide delay after hover, ms |
| 142 | `zen.view.context-menu.refresh` | `false` | — | Refresh legacy context-menu styling toggle |
| 143 | `zen.view.drag-window-from-content` | `true` | — | Drag the window by its top content area |
| 144 | `zen.view.drag-window-from-content.height-percentage` | `5` | — | Height, percent of window top, that drags the window |
| 145 | `zen.view.draggable-sidebar` | `true` | — | Sidebar panel can be dragged to resize/reposition |
| 146 | `zen.view.enable-loading-indicator` | `true` | — | Loading progress indicator in the toolbar |
| 147 | `zen.view.experimental-force-window-controls-left` | `false` | — | Force window controls to the left (experimental) |
| 148 | `zen.view.experimental-no-window-controls` | `false` | **true** | Hide native window controls entirely (experimental) |
| 149 | `zen.view.grey-out-inactive-windows` | `true` | — | Dim inactive Zen windows |
| 150 | `zen.view.hide-window-controls` | `true` | — | Hide min/max/close window buttons |
| 151 | `zen.view.overflow-webext-toolbar` | `true` | — | Overflow handling for web-extension toolbars |
| 152 | `zen.view.overflow-webext-toolbar-threshold` | `55` | — | Overflow threshold for extension toolbars |
| 153 | `zen.view.shift-down-site-on-hover` | `false` | — | Shift page content down when sidebar hover-expands |
| 154 | `zen.view.show-clear-tabs-button` | `true` | — | Show clear-all-tabs button in the sidebar |
| 155 | `zen.view.show-newtab-button-top` | `true` | — | New-tab button at the top of the vertical strip |
| 156 | `zen.view.show-scroll-to-selected-tab` | `true` | — | Button to scroll the tab strip to the selected tab |
| 157 | `zen.view.sidebar-expanded` | `true` | — | Sidebar expanded by default |
| 158 | `zen.view.sidebar-expanded.max-width` | `500` | — | Max width (px) of the expanded sidebar |
| 159 | `zen.view.use-single-toolbar` | `true` | — | Single-toolbar layout (tabs merged into nav bar) |
| 160 | `zen.view.window.scheme` | `2` | — | Window colour scheme mode (2 = dark) |
| 161 | `zen.watermark.enabled` | `true` | — | Zen watermark in new-tab/window corners |
| 162 | `zen.welcome-screen.seen` | `false` | **true** | Welcome screen already shown |
| 163 | `zen.widget.linux.transparency` | `false` | — | Linux widget transparency support |
| 164 | `zen.window-sync.enabled` | `true` | — | Sync tabs/windows across Zen windows |
| 165 | `zen.window-sync.log` | `false` | — | Window-sync debug logging |
| 166 | `zen.window-sync.open-link-in-new-unsynced-window` | `true` | — | Open links in a new unsynced window |
| 167 | `zen.window-sync.prefer-unsynced-windows` | `false` | — | Prefer unsynced windows for new links |
| 168 | `zen.window-sync.sync-only-pinned-tabs` | `false` | — | Sync only pinned tabs between windows |
| 169 | `zen.workspaces.active` | `""` | **"{130a4ebd-f87c-457a-950d-29f3d3c8d72c}"** | Currently active workspace UUID (internal) |
| 170 | `zen.workspaces.cmdline-initial-workspace` | `""` | — | Workspace UUID forced from the command line at launch |
| 171 | `zen.workspaces.continue-where-left-off` | `false` | **true** | Restore the last active workspace on startup |
| 172 | `zen.workspaces.debug` | `false` | — | Workspaces debug logging |
| 173 | `zen.workspaces.dnd-switch-padding` | `20` | — | Screen-edge padding (px) that switches space while dragging |
| 174 | `zen.workspaces.force-container-workspace` | `false` | — | Force one workspace per container identity |
| 175 | `zen.workspaces.hide-default-container-indicator` | `true` | — | Hide the default container indicator on tabs |
| 176 | `zen.workspaces.indicator-position` | `—` | **""** | Workspace indicator position override (internal) |
| 177 | `zen.workspaces.natural-scroll` | `false` | — | Natural (reverse) scrolling for workspace switching |
| 178 | `zen.workspaces.open-new-tab-if-last-unpinned-tab-is-closed` | `false` | — | Open a new tab when the last unpinned tab closes |
| 179 | `zen.workspaces.scroll-modifier-key` | `"ctrl"` | — | Modifier held while scrolling to switch workspace |
| 180 | `zen.workspaces.separate-essentials` | `true` | — | Essentials pinned section separate from workspaces |
| 181 | `zen.workspaces.show-workspace-indicator` | `—` | **true** | Show the workspace indicator in the toolbar |
| 182 | `zen.workspaces.swipe-actions` | `true` | — | Swipe gestures switch workspaces |
| 183 | `zen.workspaces.swipe-actions.delta-multiplier` | `100` | — | Swipe distance multiplier for switching |
| 184 | `zen.workspaces.swipe-actions.edge-actions` | `true` | — | Swipe actions trigger from screen edges |
| 185 | `zen.workspaces.switch-animation-duration` | `250` | — | Workspace switch animation length in ms |
| 186 | `zen.workspaces.wrap-around-navigation` | `true` | — | Workspace cycling wraps around at the ends |

Total: 186 `zen.*` flags.

## extensions.zen.* (mod prefs, this profile)

| Flag | Value |
|---|---|
| `extensions.zen-boost-hot-reload.watch-file-path` | `""` |
| `extensions.zen-boost-sync.debounce-ms` | `150` |
| `extensions.zen-boost-sync.global-boost-name` | `"Matugen"` |
| `extensions.zen-boost-sync.global-boost-source` | `"{\"domain\":\"zen-browser.app\",\"id\":\"e8622790-d365-45af-ac73-6284b266229a\",\"name\":\"Matugen\"}"` |
| `extensions.zen-boost-sync.global-preset` | `""` |
| `extensions.zen-boost-sync.notify-errors` | `true` |
| `extensions.zen-boost-sync.poll-interval` | `500` |
| `extensions.zen-boost-sync.show-toasts` | `true` |
| `extensions.zen-boost-sync.watch-folders` | `""` |
| `extensions.zen-userchrome-hot-reload.debug-logging` | `true` |
| `extensions.zen-userchrome-hot-reload.enabled` | `true` |
| `extensions.zen-userchrome-hot-reload.excluded-dirs` | `"sine-mods,JS,utils"` |
| `extensions.zen-userchrome-hot-reload.hotkey` | `"Ctrl+Shift+F5"` |
| `extensions.zen-userchrome-hot-reload.poll-interval-ms` | `"500"` |
| `extensions.zen-userchrome-hot-reload.reload-chrome` | `true` |
| `extensions.zen-userchrome-hot-reload.reload-content` | `true` |
| `extensions.zen-userchrome-hot-reload.reload-debounce-ms` | `"300"` |
| `extensions.zen-userchrome-hot-reload.reload-sine-mods` | `true` |
| `extensions.zen-userchrome-hot-reload.toast` | `true` |
| `extensions.zen-userchrome-hot-reload.watch-nested-directories` | `true` |
| `extensions.zen-userchrome-hot-reload.watch-path` | `""` |
