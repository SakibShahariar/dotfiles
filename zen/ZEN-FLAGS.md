# Zen browser flags (zen.*)

Sources: builtin defaults (`defaults/preferences/firefox.js`, Zen 1.26b), inline `get*Pref` defaults in Zen JS, and this profile's overrides. `Yours` = active profile (`xm5pwzyv.test`) value when overridden; `—` = builtin default in effect.

| # | Flag | Default | Yours |
|---|---|---|---|
| 1 | `zen.boosts.custom-fonts` | `false` | — |
| 2 | `zen.boosts.disable-on-anonymous-content` | `true` | — |
| 3 | `zen.boosts.dissolve-on-zap` | `true` | — |
| 4 | `zen.boosts.enabled` | `true` | — |
| 5 | `zen.boosts.invert-channel-floor` | `15` | — |
| 6 | `zen.browser-toolbar.enabled` | `true` | — |
| 7 | `zen.browser-toolbar.full-url` | `false` | — |
| 8 | `zen.browser-toolbar.tint-from-page` | `true` | — |
| 9 | `zen.containers.create-default-identities` | `false` | — |
| 10 | `zen.ctrlTab.show-pending-tabs` | `false` | — |
| 11 | `zen.developer-mode.show-callout` | `true` | — |
| 12 | `zen.developer-mode.unlocked` | `false` | **true** |
| 13 | `zen.downloads.download-animation` | `true` | — |
| 14 | `zen.downloads.download-animation-duration` | `1000` | — |
| 15 | `zen.downloads.icon-popup-position` | `0` | — |
| 16 | `zen.folders.max-subfolders` | `5` | — |
| 17 | `zen.folders.owned-tabs-in-folder` | `false` | — |
| 18 | `zen.folders.search.enabled` | `true` | — |
| 19 | `zen.folders.search.hover-delay` | `500` | — |
| 20 | `zen.glance.activation-modifiers` | `"shift"` | **"alt"** |
| 21 | `zen.glance.animation-duration` | `400` | — |
| 22 | `zen.glance.deactivate-docshell-during-animation` | `false` | — |
| 23 | `zen.glance.enable-contextmenu-search` | `true` | — |
| 24 | `zen.glance.open-essential-external-links` | `true` | — |
| 25 | `zen.haptic-feedback.enabled` | `true` | — |
| 26 | `zen.injections.match-urls` | `"https://zen-browser.app/*", locked` | — |
| 27 | `zen.keyboard.global-shortcuts.enabled` | `false` | — |
| 28 | `zen.keyboard.shortcuts.override-page-shortcuts` | `true` | — |
| 29 | `zen.library.enabled` | `true` | — |
| 30 | `zen.library.hidden-tabs` | `""` | — |
| 31 | `zen.library.history.closed-tabs` | `false` | — |
| 32 | `zen.library.last-tab` | `"history"` | **"downloads"** |
| 33 | `zen.library.media.enabled` | `false` | **true** |
| 34 | `zen.library.media.folders` | `"downloads,documents,pictures"` | — |
| 35 | `zen.library.migrated-downloads-button` | `—` | **true** |
| 36 | `zen.little-window.global-shortcut-notice-dismissed` | `false` | — |
| 37 | `zen.little-window.intro-dismissed` | `—` | **true** |
| 38 | `zen.little-window.link-activation-method` | `"accel+alt"` | — |
| 39 | `zen.little-window.urlbar-opens-new-window` | `true` | — |
| 40 | `zen.live-folders.github.skip-new-pr-ui-check` | `false` | — |
| 41 | `zen.live-folders.promotion.shown` | `false` | — |
| 42 | `zen.mediacontrols.enabled` | `true` | — |
| 43 | `zen.migration.bookmarks-as-pinned-folders` | `true` | — |
| 44 | `zen.migration.bookmarks-as-pinned-folders.max-tabs` | `250` | — |
| 45 | `zen.mods.last-update` | `—` | **1794662655** |
| 46 | `zen.mods.milestone` | `—` | **"1.24.2b"** |
| 47 | `zen.mods.updated-value-observer` | `false` | **true** |
| 48 | `zen.pinned-tab-manager.close-shortcut-behavior` | `"reset-unload-switch"` | — |
| 49 | `zen.pinned-tab-manager.debug` | `false` | — |
| 50 | `zen.pinned-tab-manager.restore-pinned-tabs-to-pinned-url` | `false` | — |
| 51 | `zen.pinned-tab-manager.wheel-close-if-pending` | `true` | — |
| 52 | `zen.session-store.backup-file` | `true` | — |
| 53 | `zen.session-store.last-build-id` | `—` | **"20261210081844"** |
| 54 | `zen.session-store.log` | `false` | — |
| 55 | `zen.session-store.log-tab-entries` | `false` | — |
| 56 | `zen.session-store.restore-unsynced-windows` | `true` | — |
| 57 | `zen.session-store.use-size-hints` | `true` | — |
| 58 | `zen.share.base-url` | `"https://share.zen-browser.app"` | — |
| 59 | `zen.share.display-name` | `""` | — |
| 60 | `zen.share.dont-ask-before-sharing` | `false` | — |
| 61 | `zen.share.secret-key` | `""` | — |
| 62 | `zen.spaces-sync.debug` | `false` | — |
| 63 | `zen.spaces-sync.first-sync-animation-shown` | `—` | **true** |
| 64 | `zen.spaces-sync.normal-tabs` | `false` | — |
| 65 | `zen.spaces.lock.enabled` | `true` | — |
| 66 | `zen.spaces.lock.idle-minutes` | `5` | — |
| 67 | `zen.spaces.lock.settle-delay-ms` | `800` | — |
| 68 | `zen.splitView.drag-over-split-delayMC` | `500` | — |
| 69 | `zen.splitView.drag-over-split-threshold` | `40` | — |
| 70 | `zen.splitView.enable-drag-over-split` | `true` | — |
| 71 | `zen.splitView.enable-tab-click-split` | `true` | — |
| 72 | `zen.splitView.enable-tab-drop` | `true` | — |
| 73 | `zen.splitView.link-activation-method` | `"alt"` | — |
| 74 | `zen.splitView.min-resize-width` | `10` | — |
| 75 | `zen.splitView.rearrange-hover-size` | `24` | — |
| 76 | `zen.startup.smooth-scroll-in-tabs` | `true` | — |
| 77 | `zen.tabs.close-on-back-with-no-history` | `true` | — |
| 78 | `zen.tabs.close-window-with-empty` | `true` | — |
| 79 | `zen.tabs.ctrl-tab.ignore-essential-tabs` | `false` | — |
| 80 | `zen.tabs.ctrl-tab.ignore-pending-tabs` | `false` | — |
| 81 | `zen.tabs.dnd-switch-space-delay` | `500` | — |
| 82 | `zen.tabs.essentials.max` | `12` | — |
| 83 | `zen.tabs.folder-dragover-threshold-percent` | `20` | — |
| 84 | `zen.tabs.open-pinned-in-new-tab` | `true` | — |
| 85 | `zen.tabs.rename-tabs` | `true` | — |
| 86 | `zen.tabs.select-recently-used-on-close` | `true` | — |
| 87 | `zen.tabs.show-newtab-vertical` | `true` | **false** |
| 88 | `zen.tabs.vertical` | `true` | — |
| 89 | `zen.tabs.vertical.right-side` | `false` | — |
| 90 | `zen.theme.accent-color` | `"AccentColor"` | — |
| 91 | `zen.theme.acrylic-sidebar` | `false` | — |
| 92 | `zen.theme.acrylic-urlbar` | `true` | — |
| 93 | `zen.theme.border-radius` | `-1` | — |
| 94 | `zen.theme.content-element-separation` | `8` | — |
| 95 | `zen.theme.dark-mode-bias` | `"0.3"` | — |
| 96 | `zen.theme.disable-lightweight` | `true` | — |
| 97 | `zen.theme.essentials-favicon-bg` | `true` | — |
| 98 | `zen.theme.essentials-unread-dot` | `false` | — |
| 99 | `zen.theme.gradient-legacy-version` | `1` | — |
| 100 | `zen.theme.gradient.show-custom-colors` | `false` | — |
| 101 | `zen.theme.hide-tab-throbber` | `true` | — |
| 102 | `zen.theme.hide-unified-extensions-button` | `true` | — |
| 103 | `zen.theme.styled-status-panel` | `false` | — |
| 104 | `zen.theme.use-system-colors` | `false` | **true** |
| 105 | `zen.themes.disable-all` | `false` | — |
| 106 | `zen.ui.migration.compact-mode-button-added` | `—` | **true** |
| 107 | `zen.ui.migration.version` | `—` | **10** |
| 108 | `zen.updates.last-build-id` | `—` | **"20261210081844"** |
| 109 | `zen.updates.last-version` | `—` | **"1.26b"** |
| 110 | `zen.updates.show-update-notification` | `true` | — |
| 111 | `zen.urlbar.behavior` | `"floating-on-type"` | — |
| 112 | `zen.urlbar.enable-overrides` | `false` | — |
| 113 | `zen.urlbar.hide-one-offs` | `true` | — |
| 114 | `zen.urlbar.open-on-startup` | `true` | — |
| 115 | `zen.urlbar.replace-newtab` | `true` | — |
| 116 | `zen.urlbar.show-contextual-id` | `false` | — |
| 117 | `zen.urlbar.show-domain-only-in-sidebar` | `true` | — |
| 118 | `zen.urlbar.show-pinned` | `true` | — |
| 119 | `zen.urlbar.show-pip-button` | `false` | — |
| 120 | `zen.urlbar.show-protections-icon` | `false` | — |
| 121 | `zen.urlbar.show-sponsored` | `false` | — |
| 122 | `zen.urlbar.single-toolbar-show-copy-url` | `true` | — |
| 123 | `zen.urlbar.single-toolbar-show-zoom-button` | `false` | — |
| 124 | `zen.urlbar.suggestions-learner` | `—` | **"{\"Browser:ReloadSkipCache\":-5,\"zen:extension-{61c7bb0d-21b3-4d14-a079-a0bb4d0f13ba}\":-1,\"Tools:Addons\":-3,\"cmd_zenOpenZenThemePicker\":-5,\"cmd_zenToggleLibrary\":-5,\"Tools:PrivateBrowsing\":-5,\"cmd_newNavigator\":-5,\"cmd_zenOpenSpaceRoutingSettings\":-5,\"zen:extension-mediagrab@github.com\":-2,\"Browser:PrevTab\":-1,\"Browser:Screenshot\":-1,\"zen:extension-sponsorBlocker@ajay.app\":-1,\"zen:extension-{b9db16a4-6edc-47ec-a1f4-b86292ed211d}\":-1}"** |
| 125 | `zen.urlbar.suggestions.quick-actions` | `true` | — |
| 126 | `zen.urlbar.wait-to-clear` | `45000` | — |
| 127 | `zen.view.borderless-fullscreen` | `true` | — |
| 128 | `zen.view.compact.animate-sidebar` | `true` | — |
| 129 | `zen.view.compact.debug` | `false` | — |
| 130 | `zen.view.compact.enable-at-startup` | `false` | false |
| 131 | `zen.view.compact.hide-tabbar` | `true` | — |
| 132 | `zen.view.compact.hide-toolbar` | `false` | — |
| 133 | `zen.view.compact.hover-hack-delay` | `0` | — |
| 134 | `zen.view.compact.outside-window-edge-offset.horizontal` | `200` | — |
| 135 | `zen.view.compact.outside-window-edge-offset.vertical` | `100` | — |
| 136 | `zen.view.compact.show-background-tab-toast` | `true` | — |
| 137 | `zen.view.compact.show-sidebar-and-toolbar-on-hover` | `true` | — |
| 138 | `zen.view.compact.sidebar-keep-hover.duration` | `150` | — |
| 139 | `zen.view.compact.toolbar-flash-popup` | `false` | — |
| 140 | `zen.view.compact.toolbar-flash-popup.duration` | `800` | — |
| 141 | `zen.view.compact.toolbar-hide-after-hover.duration` | `1000` | — |
| 142 | `zen.view.context-menu.refresh` | `false` | — |
| 143 | `zen.view.drag-window-from-content` | `true` | — |
| 144 | `zen.view.drag-window-from-content.height-percentage` | `5` | — |
| 145 | `zen.view.draggable-sidebar` | `true` | — |
| 146 | `zen.view.enable-loading-indicator` | `true` | — |
| 147 | `zen.view.experimental-force-window-controls-left` | `false` | — |
| 148 | `zen.view.experimental-no-window-controls` | `false` | **true** |
| 149 | `zen.view.grey-out-inactive-windows` | `true` | — |
| 150 | `zen.view.hide-window-controls` | `true` | — |
| 151 | `zen.view.overflow-webext-toolbar` | `true` | — |
| 152 | `zen.view.overflow-webext-toolbar-threshold` | `55` | — |
| 153 | `zen.view.shift-down-site-on-hover` | `false` | — |
| 154 | `zen.view.show-clear-tabs-button` | `true` | — |
| 155 | `zen.view.show-newtab-button-top` | `true` | — |
| 156 | `zen.view.show-scroll-to-selected-tab` | `true` | — |
| 157 | `zen.view.sidebar-expanded` | `true` | — |
| 158 | `zen.view.sidebar-expanded.max-width` | `500` | — |
| 159 | `zen.view.use-single-toolbar` | `true` | — |
| 160 | `zen.view.window.scheme` | `2` | — |
| 161 | `zen.watermark.enabled` | `true` | — |
| 162 | `zen.welcome-screen.seen` | `false` | **true** |
| 163 | `zen.widget.linux.transparency` | `false` | — |
| 164 | `zen.window-sync.enabled` | `true` | — |
| 165 | `zen.window-sync.log` | `false` | — |
| 166 | `zen.window-sync.open-link-in-new-unsynced-window` | `true` | — |
| 167 | `zen.window-sync.prefer-unsynced-windows` | `false` | — |
| 168 | `zen.window-sync.sync-only-pinned-tabs` | `false` | — |
| 169 | `zen.workspaces.active` | `""` | **"{130a4ebd-f87c-457a-950d-29f3d3c8d72c}"** |
| 170 | `zen.workspaces.cmdline-initial-workspace` | `""` | — |
| 171 | `zen.workspaces.continue-where-left-off` | `false` | **true** |
| 172 | `zen.workspaces.debug` | `false` | — |
| 173 | `zen.workspaces.dnd-switch-padding` | `20` | — |
| 174 | `zen.workspaces.force-container-workspace` | `false` | — |
| 175 | `zen.workspaces.hide-default-container-indicator` | `true` | — |
| 176 | `zen.workspaces.indicator-position` | `—` | **""** |
| 177 | `zen.workspaces.natural-scroll` | `false` | — |
| 178 | `zen.workspaces.open-new-tab-if-last-unpinned-tab-is-closed` | `false` | — |
| 179 | `zen.workspaces.scroll-modifier-key` | `"ctrl"` | — |
| 180 | `zen.workspaces.separate-essentials` | `true` | — |
| 181 | `zen.workspaces.show-workspace-indicator` | `—` | **true** |
| 182 | `zen.workspaces.swipe-actions` | `true` | — |
| 183 | `zen.workspaces.swipe-actions.delta-multiplier` | `100` | — |
| 184 | `zen.workspaces.swipe-actions.edge-actions` | `true` | — |
| 185 | `zen.workspaces.switch-animation-duration` | `250` | — |
| 186 | `zen.workspaces.wrap-around-navigation` | `true` | — |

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
