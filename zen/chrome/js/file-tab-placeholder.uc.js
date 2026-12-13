"use strict";

// Marks file:// tabs with data-zen-file-tab so mods/tabs.css can show
// the document placeholder for favicon-less tabs. All other src-less
// tabs (about:, loading web) keep the stock globe via the base rule.
(function () {
  const ATTR = "data-zen-file-tab";

  function schemeOf(tab) {
    // Nested glance tabs may lack linkedBrowser; inherit from the
    // enclosing tab in that case.
    for (let el = tab; el; el = el.parentElement?.closest(".tabbrowser-tab")) {
      try {
        const scheme = el.linkedBrowser?.currentURI?.scheme;
        if (scheme) return scheme;
      } catch {}
      if (!el.parentElement) break;
    }
    return "";
  }

  function mark(tab) {
    if (!tab?.setAttribute) return;
    if (schemeOf(tab) === "file") tab.setAttribute(ATTR, "true");
    else tab.removeAttribute(ATTR);
  }

  function markAll() {
    for (const tab of gBrowser.tabs) mark(tab);
  }

  function onTabEvent(event) {
    mark(event.target);
  }

  function onURIChange(event) {
    const tab = gBrowser.getTabForBrowser?.(event.target);
    if (tab) mark(tab);
  }

  markAll();
  gBrowser.tabContainer.addEventListener("TabOpen", onTabEvent, true);
  gBrowser.tabContainer.addEventListener("TabSelect", onTabEvent, true);
  window.addEventListener("DOMURIChange", onURIChange, true);

  window.addUnloadListener?.(() => {
    gBrowser.tabContainer.removeEventListener("TabOpen", onTabEvent, true);
    gBrowser.tabContainer.removeEventListener("TabSelect", onTabEvent, true);
    window.removeEventListener("DOMURIChange", onURIChange, true);
  });
})();
