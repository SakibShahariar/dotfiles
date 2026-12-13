# Zen browser flags (zen.*)

Defaults from Zen 1.26b (`defaults/preferences/firefox.js` in browser omni.ja).
`*` = overridden in your active profile; value after `→` is your current value.

## zen.boosts.*
- `zen.boosts.custom-fonts` = false
- `zen.boosts.disable-on-anonymous-content` = true
- `zen.boosts.dissolve-on-zap` = true
- `zen.boosts.enabled` = true
- `zen.boosts.invert-channel-floor` = 15

## zen.browser-toolbar.*
- `zen.browser-toolbar.enabled` = true
- `zen.browser-toolbar.full-url` = false
- `zen.browser-toolbar.tint-from-page` = true

## zen.containers.*
- `zen.containers.create-default-identities` = false

## zen.ctrlTab.*
- `zen.ctrlTab.show-pending-tabs` = false

## zen.developer-mode.*
- `zen.developer-mode.show-callout` = true
- `*` `zen.developer-mode.unlocked` = false → **true**

## zen.downloads.*
- `zen.downloads.download-animation` = true
- `zen.downloads.download-animation-duration` = 1000
- `zen.downloads.icon-popup-position` = 0

## zen.folders.*
- `zen.folders.max-subfolders` = 5
- `zen.folders.owned-tabs-in-folder` = false
- `zen.folders.search.enabled` = true
- `zen.folders.search.hover-delay` = 500

## zen.glance.*
- `*` `zen.glance.activation-modifiers` = "shift" → **"alt"**
- `zen.glance.animation-duration` = 400
- `zen.glance.deactivate-docshell-during-animation` = false
- `zen.glance.enable-contextmenu-search` = true
- `zen.glance.open-essential-external-links` = true

## zen.haptic-feedback.*
- `zen.haptic-feedback.enabled` = true

## zen.injections.*
- `zen.injections.match-urls` = "https://zen-browser.app/*", locked

## zen.keyboard.*
- `zen.keyboard.shortcuts.override-page-shortcuts` = true

## zen.library.*
- `zen.library.enabled` = true
- `zen.library.hidden-tabs` = ""
- `zen.library.history.closed-tabs` = false
- `*` `zen.library.last-tab` = "history" → **"downloads"**
- `*` `zen.library.media.enabled` = false → **true**
- `zen.library.media.folders` = "downloads,documents,pictures"

## zen.little-window.*
- `zen.little-window.link-activation-method` = "accel+alt"
- `zen.little-window.urlbar-opens-new-window` = true

## zen.live-folders.*
- `zen.live-folders.github.skip-new-pr-ui-check` = false

## zen.mediacontrols.*
- `zen.mediacontrols.enabled` = true

## zen.migration.*
- `zen.migration.bookmarks-as-pinned-folders` = true
- `zen.migration.bookmarks-as-pinned-folders.max-tabs` = 250

## zen.mods.*
- `*` `zen.mods.updated-value-observer` = false → **true**

## zen.pinned-tab-manager.*
- `zen.pinned-tab-manager.close-shortcut-behavior` = "reset-unload-switch"
- `zen.pinned-tab-manager.debug` = false
- `zen.pinned-tab-manager.restore-pinned-tabs-to-pinned-url` = false
- `zen.pinned-tab-manager.wheel-close-if-pending` = true

## zen.session-store.*
- `zen.session-store.backup-file` = true
- `zen.session-store.log` = false
- `zen.session-store.restore-unsynced-windows` = true

## zen.share.*
- `zen.share.base-url` = "https://share.zen-browser.app"
- `zen.share.display-name` = ""
- `zen.share.dont-ask-before-sharing` = false
- `zen.share.secret-key` = ""

## zen.spaces.*
- `zen.spaces.lock.enabled` = true
- `zen.spaces.lock.idle-minutes` = 5
- `zen.spaces.lock.settle-delay-ms` = 800

## zen.spaces-sync.*
- `zen.spaces-sync.debug` = false
- `zen.spaces-sync.normal-tabs` = false

## zen.splitView.*
- `zen.splitView.drag-over-split-delayMC` = 500
- `zen.splitView.drag-over-split-threshold` = 40
- `zen.splitView.enable-drag-over-split` = true
- `zen.splitView.enable-tab-click-split` = true
- `zen.splitView.enable-tab-drop` = true
- `zen.splitView.link-activation-method` = "alt"
- `zen.splitView.min-resize-width` = 10
- `zen.splitView.rearrange-hover-size` = 24

## zen.startup.*
- `zen.startup.smooth-scroll-in-tabs` = true

## zen.tabs.*
- `zen.tabs.close-on-back-with-no-history` = true
- `zen.tabs.close-window-with-empty` = true
- `zen.tabs.ctrl-tab.ignore-essential-tabs` = false
- `zen.tabs.ctrl-tab.ignore-pending-tabs` = false
- `zen.tabs.dnd-switch-space-delay` = 500
- `zen.tabs.essentials.max` = 12
- `zen.tabs.folder-dragover-threshold-percent` = 20
- `zen.tabs.open-pinned-in-new-tab` = true
- `zen.tabs.rename-tabs` = true
- `zen.tabs.select-recently-used-on-close` = true
- `*` `zen.tabs.show-newtab-vertical` = true → **false**
- `zen.tabs.vertical` = true
- `zen.tabs.vertical.right-side` = false

## zen.theme.*
- `zen.theme.accent-color` = "AccentColor"
- `zen.theme.acrylic-sidebar` = false
- `zen.theme.acrylic-urlbar` = true
- `zen.theme.border-radius` = -1
- `zen.theme.content-element-separation` = 8
- `zen.theme.dark-mode-bias` = "0.3"
- `zen.theme.disable-lightweight` = true
- `zen.theme.essentials-favicon-bg` = true
- `zen.theme.essentials-unread-dot` = false
- `zen.theme.gradient.show-custom-colors` = false
- `zen.theme.hide-tab-throbber` = true
- `zen.theme.hide-unified-extensions-button` = true
- `zen.theme.styled-status-panel` = false
- `*` `zen.theme.use-system-colors` = false → **true**

## zen.updates.*
- `zen.updates.show-update-notification` = true

## zen.urlbar.*
- `zen.urlbar.behavior` = "floating-on-type"
- `zen.urlbar.enable-overrides` = false
- `zen.urlbar.hide-one-offs` = true
- `zen.urlbar.open-on-startup` = true
- `zen.urlbar.replace-newtab` = true
- `zen.urlbar.show-contextual-id` = false
- `zen.urlbar.show-domain-only-in-sidebar` = true
- `zen.urlbar.show-pinned` = true
- `zen.urlbar.show-pip-button` = false
- `zen.urlbar.show-protections-icon` = false
- `zen.urlbar.show-sponsored` = false
- `zen.urlbar.single-toolbar-show-copy-url` = true
- `zen.urlbar.single-toolbar-show-zoom-button` = false
- `zen.urlbar.suggestions.quick-actions` = true
- `zen.urlbar.wait-to-clear` = 45000

## zen.view.*
- `zen.view.borderless-fullscreen` = true
- `zen.view.compact.animate-sidebar` = true
- `zen.view.compact.debug` = false
- `zen.view.compact.hide-tabbar` = true
- `zen.view.compact.hide-toolbar` = false
- `zen.view.compact.outside-window-edge-offset.horizontal` = 200
- `zen.view.compact.outside-window-edge-offset.vertical` = 100
- `zen.view.compact.show-background-tab-toast` = true
- `zen.view.compact.show-sidebar-and-toolbar-on-hover` = true
- `zen.view.compact.sidebar-keep-hover.duration` = 150
- `zen.view.compact.toolbar-flash-popup` = false
- `zen.view.compact.toolbar-flash-popup.duration` = 800
- `zen.view.compact.toolbar-hide-after-hover.duration` = 1000
- `zen.view.context-menu.refresh` = false
- `zen.view.drag-window-from-content` = true
- `zen.view.drag-window-from-content.height-percentage` = 5
- `zen.view.draggable-sidebar` = true
- `zen.view.enable-loading-indicator` = true
- `zen.view.experimental-force-window-controls-left` = false
- `*` `zen.view.experimental-no-window-controls` = false → **true**
- `zen.view.grey-out-inactive-windows` = true
- `zen.view.hide-window-controls` = true
- `zen.view.overflow-webext-toolbar` = true
- `zen.view.overflow-webext-toolbar-threshold` = 55
- `zen.view.shift-down-site-on-hover` = false
- `zen.view.show-clear-tabs-button` = true
- `zen.view.show-newtab-button-top` = true
- `zen.view.show-scroll-to-selected-tab` = true
- `zen.view.sidebar-expanded` = true
- `zen.view.sidebar-expanded.max-width` = 500
- `zen.view.use-single-toolbar` = true
- `zen.view.window.scheme` = 2

## zen.watermark.*
- `zen.watermark.enabled` = true

## zen.welcome-screen.*
- `*` `zen.welcome-screen.seen` = false → **true**

## zen.widget.*
- `zen.widget.linux.transparency` = false

## zen.window-sync.*
- `zen.window-sync.enabled` = true
- `zen.window-sync.log` = false
- `zen.window-sync.open-link-in-new-unsynced-window` = true
- `zen.window-sync.prefer-unsynced-windows` = false
- `zen.window-sync.sync-only-pinned-tabs` = false

## zen.workspaces.*
- `*` `zen.workspaces.continue-where-left-off` = false → **true**
- `zen.workspaces.debug` = false
- `zen.workspaces.dnd-switch-padding` = 20
- `zen.workspaces.force-container-workspace` = false
- `zen.workspaces.hide-default-container-indicator` = true
- `zen.workspaces.natural-scroll` = false
- `zen.workspaces.open-new-tab-if-last-unpinned-tab-is-closed` = false
- `zen.workspaces.scroll-modifier-key` = "ctrl"
- `zen.workspaces.separate-essentials` = true
- `zen.workspaces.swipe-actions` = true
- `zen.workspaces.swipe-actions.delta-multiplier` = 100
- `zen.workspaces.swipe-actions.edge-actions` = true
- `zen.workspaces.switch-animation-duration` = 250
- `zen.workspaces.wrap-around-navigation` = true

## Only in your profile (no builtin default)
- `zen.library.migrated-downloads-button` = true
- `zen.little-window.intro-dismissed` = true
- `zen.mods.last-update` = 1794662655
- `zen.mods.milestone` = "1.24.2b"
- `zen.session-store.last-build-id` = "20261210081844"
- `zen.spaces-sync.first-sync-animation-shown` = true
- `zen.ui.migration.compact-mode-button-added` = true
- `zen.ui.migration.version` = 10
- `zen.updates.last-build-id` = "20261210081844"
- `zen.updates.last-version` = "1.26b"
- `zen.urlbar.suggestions-learner` = "{\"Browser:ReloadSkipCache\":-5,\"zen:extension-{61c7bb0d-21b3-4d14-a079-a0bb4d0f13ba}...
- `zen.view.compact.enable-at-startup` = false
- `zen.workspaces.active` = "{130a4ebd-f87c-457a-950d-29f3d3c8d72c}"
- `zen.workspaces.indicator-position` = ""
- `zen.workspaces.show-workspace-indicator` = true

## extensions.zen.* (mod prefs in your profile)
- `extensions.zen-boost-hot-reload.watch-file-path` = ""
- `extensions.zen-boost-sync.debounce-ms` = 150
- `extensions.zen-boost-sync.global-boost-name` = "Matugen"
- `extensions.zen-boost-sync.global-boost-source` = "{\"domain\":\"zen-browser.app\",\"id\":\"e8622790-d365-45af-ac73-6284b266229a\",\"name...
- `extensions.zen-boost-sync.global-preset` = ""
- `extensions.zen-boost-sync.notify-errors` = true
- `extensions.zen-boost-sync.poll-interval` = 500
- `extensions.zen-boost-sync.show-toasts` = true
- `extensions.zen-boost-sync.watch-folders` = ""
- `extensions.zen-userchrome-hot-reload.debug-logging` = true
- `extensions.zen-userchrome-hot-reload.enabled` = true
- `extensions.zen-userchrome-hot-reload.excluded-dirs` = "sine-mods,JS,utils"
- `extensions.zen-userchrome-hot-reload.hotkey` = "Ctrl+Shift+F5"
- `extensions.zen-userchrome-hot-reload.poll-interval-ms` = "500"
- `extensions.zen-userchrome-hot-reload.reload-chrome` = true
- `extensions.zen-userchrome-hot-reload.reload-content` = true
- `extensions.zen-userchrome-hot-reload.reload-debounce-ms` = "300"
- `extensions.zen-userchrome-hot-reload.reload-sine-mods` = true
- `extensions.zen-userchrome-hot-reload.toast` = true
- `extensions.zen-userchrome-hot-reload.watch-nested-directories` = true
- `extensions.zen-userchrome-hot-reload.watch-path` = ""
