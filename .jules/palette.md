## 2026-05-28 - Adding aria-expanded to collapsible content
**Learning:** Discovered that the `CategoryHeader` component in `RoutePanel` was missing the `aria-expanded` attribute, which is a key accessibility standard for elements that toggle content visibility. This pattern is likely common in this app.
**Action:** Always add `aria-expanded={isOpen}` to buttons that toggle the visibility of content sections (accordions, dropdowns, etc.) to ensure screen readers can properly convey the state to users.
