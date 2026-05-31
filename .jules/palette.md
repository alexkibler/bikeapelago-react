## YYYY-MM-DD - [Title]
**Learning:** [UX/a11y insight]
**Action:** [How to apply next time]
## YYYY-MM-DD - Missing aria-expanded on accordion headers
**Learning:** React collapsible section headers (like the Node Category headers in RoutePanel) lack the `aria-expanded` attribute, leaving screen reader users unaware of the panel's current toggle state.
**Action:** Always add `aria-expanded={isOpen}` to buttons that control the visibility of a collapsible region to provide proper contextual feedback to assistive technologies.
