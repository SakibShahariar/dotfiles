"use strict";

// Marks file:// tabs with data-zen-file-tab so mods/tabs.css can show
// the document placeholder for favicon-less tabs. All other src-less
// tabs (about:, loading web) keep the stock globe via the base rule.
(function () {
  const ATTR = "data-zen-file-tab";
  const PREFIX = "[file-tab-placeholder]";

  function schemeOf(tab) {
    // Nested glance tabs may lack linkedBrowser; inherit from the
    // enclosing tab in that case.
    for (let el = tab; el; el = el.parentElement?.closest(".tabbrowser-tab")) {
      try {
        const scheme = el.linkedBrowser?.currentURI?.scheme;
        if (scheme) return scheme;
      } catch {}
    }
    return "";
  }

  function mark(tab) {
    if (!tab?.setAttribute) return;
    if (schemeOf(tab) === "file") tab.setAttribute(ATTR, "true");
    else tab.removeAttribute(ATTR);
  }

  function innerMarkAll(gBrowser) {
    let marked = 0;
    for (const tab of gBrowser.tabs) {
      mark(tab);
      if (tab.hasAttribute(ATTR)) marked++;
    }
    console.warn(`${PREFIX} init: ${marked} file tab(s) marked`);
  }

  function onTabEvent(event) {
    mark(event.target);
  }

  function onURIChange(event, gBrowser) {
    const tab = gBrowser.getTabForBrowser?.(event.target);
    if (tab) mark(tab);
  }

  function init() {
    const gBrowser = window.gBrowser;
    if (!gBrowser?.tabs) {
      console.warn(`${PREFIX} gBrowser not ready, retrying on load`);
      window.addEventListener("load", init, { once: true });
      return;
    }

    innerMarkAll(gBrowser);
    gBrowser.tabContainer.addEventListener("TabOpen", onTabEvent, true);
    gBrowser.tabContainer.addEventListener("TabSelect", onTabEvent, true);
    const uriHandler = (e) => onURIChange(e, gBrowser);
    window.addEventListener("DOMURIChange", uriHandler, true);
    const observer = new MutationObserver((mutations) => {
      for (const mutation of mutations) {
        for (const node of mutation.addedNodes) {
          if (node.nodeType === 1 && node.classList?.contains("tabbrowser-tab")) {
            mark(node);
          }
        }
      }
    });
    observer.observe(gBrowser.tabContainer, { childList: true, subtree: true });

    window.addUnloadListener?.(() => {
      gBrowser.tabContainer.removeEventListener("TabOpen", onTabEvent, true);
      gBrowser.tabContainer.removeEventListener("TabSelect", onTabEvent, true);
      window.removeEventListener("DOMURIChange", uriHandler, true);
      observer.disconnect();
    });
  }

  if (window.gBrowser?.tabs) init();
  else window.addEventListener("load", init, { once: true });
})();
