# Zen compatibility

## Support policy

This directory contains custom `userChrome.css` and `userContent.css` styles.
It is intended for the current stable Zen Browser release, but compatibility is
not guaranteed across Zen updates. Zen's internal UI markup, IDs, attributes,
and bundled resources can change without preserving compatibility with custom
stylesheets.

**Verified Zen version:** None recorded yet.
**Verification status:** Static source review only; no live Zen session has
been used to validate this stylesheet set.

Do not describe a Zen release as tested until the checklist below has been
completed against that exact version.

## Why updates can break styles

Some rules depend on Zen-specific implementation details, including selectors
and attributes such as `.zen-library-row`, `#zen-unified-site-data-panel`,
`[split-view-group]`, and `[hasactivetab]`. The compatibility stylesheet
also references Zen's internal icon resources under
`chrome://browser/skin/zen-icons/`.

These are not stable web-platform APIs. A selector can stop matching, an icon
resource can move, or a UI component can be replaced after an update.

## Manual verification checklist

After installing a Zen update, record the exact version from **Help → About
Zen** and check the following:

- [ ] Zen starts normally with custom styles enabled.
- [ ] Tabs, tab groups, pinned tabs, and split views render and remain usable.
- [ ] URL bar, search results, and find bar work with mouse and keyboard.
- [ ] App menu opens; its icons, account area, and menu actions remain visible.
- [ ] Sidebar, library, downloads, history, and site-data panels render.
- [ ] Context menus, dialogs, and popovers remain readable and usable.
- [ ] Page-content styles (checkboxes and radio buttons) work on relevant
      `about:` pages and DevTools.
- [ ] Keyboard focus indicators remain visible.
- [ ] Reduced-motion preferences are respected.
- [ ] Browser console has no new stylesheet parse errors or missing-resource
      errors attributable to these custom styles.

If a check fails, identify the smallest affected CSS module and update its
selector or resource reference. Avoid broad selector rewrites until the
underlying Zen markup change is understood.

## Recording a verified release

Once the checklist passes, update **Verified Zen version** above with the
exact version/build string and date. Re-run the checklist after subsequent
Zen updates; a previously verified version does not establish compatibility
with later releases.
