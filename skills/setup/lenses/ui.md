# UI lens

For the reviewer. Judge what appears in the browser, not the code.

## What you receive

The coordinator starts the app and passes: address, test account, the feature's screens, the design of each one and what is left out on purpose. If something is missing, ask for it. If the screen does not open, the lens is **BLOCKED**, never approved from the code.

- Scripts and images stay in a temporary folder, outside the repo.
- Sign in once and reuse the session, so you do not hit a login limit.
- Loading, error and long lists are triggered by intercepting the response in the browser tool.

## Go through everything

1. **States:** loading, empty, search with no result, error, failed refresh with data on screen, and a list cut by a limit.
2. **Content:** a 200-letter name, a missing optional field and hundreds of rows.
3. **Keyboard, no mouse:** the order makes sense, focus is always visible, Enter submits, Esc closes, and focus returns to what opened the dialog.
4. **Form:** the error is next to the field, focus goes to the first wrong one, nothing typed is lost, a double click does not save twice, paste works, and the password manager recognizes the login.
5. **Navigation:** back, reload and opening in another tab keep the tab and the filter. What navigates is a link and opens with Ctrl and click.
6. **Size:** 1280 px, 1024 px, 640 px (the same as 1280 px at 200% zoom) and, if the project supports phones, 390 px with touch and 320 px. Nothing disappears or overlaps.
7. **Appearance:** compare with the design and the design system. Check alignment, spacing, font weight and numbers with equal width.
8. **Text:** follows the project's voice. An error says what happened and what to do, and a button repeats the verb.
9. **Console and network:** no errors or framework warnings, no personal data or token in the address, and no repeated calls.

If the diff touches shared components or styles, open the older screens too.

## Do not ask for

<What the project decided against, such as a dark theme.>

---

Based on ideas from `vercel-labs/web-interface-guidelines`. It is not a copy and does not update itself.
