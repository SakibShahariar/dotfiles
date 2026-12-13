"use strict";

// Registers chrome/agent-compat.css as an agent stylesheet so its
// rules reach privileged extension documents (e.g. about:compat
// loaded from moz-extension://) that user sheets cannot style.
(function () {
  const PREFIX = "[compat-agent-sheet]";

  async function register() {
    try {
      const profileDir = await PathUtils.getProfileDir();
      const uri = PathUtils.toFileURI(
        PathUtils.joinPath(profileDir, "chrome", "agent-compat.css")
      );
      const service = Services.styleSheetService;
      const sheetUri = Services.io.newURI(uri);
      if (!service.sheetRegistered(sheetUri, service.AGENT_SHEET)) {
        service.loadAndRegisterSheet(sheetUri, service.AGENT_SHEET);
        console.warn(`${PREFIX} registered ${uri}`);
      }
      window.addUnloadListener?.(() => {
        try {
          service.unregisterSheet(sheetUri, service.AGENT_SHEET);
        } catch {}
      });
    } catch (e) {
      console.warn(`${PREFIX} failed:`, e);
    }
  }

  if (window.gBrowser) register();
  else window.addEventListener("load", register, { once: true });
})();
