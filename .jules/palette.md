## 2026-07-01 - [Label in Name Anti-Pattern]
**Learning:** Added aria-label to elements that already have perfectly descriptive visible text violates WCAG 2.5.3 (Label in Name). Assistive tech users relying on speech recognition who say "Click Items" won't be able to activate the button if the aria-label is "Toggle Inventory Panel".
**Action:** Only use aria-label on icon-only interactive elements without visible text, or ensure the aria-label contains the visible text verbatim.
