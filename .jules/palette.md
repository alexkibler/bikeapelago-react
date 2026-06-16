## 2024-06-16 - Contextual bindings for accordion triggers
**Learning:** Found that accordion-style toggle buttons (like CategoryHeader) lacked ARIA attributes tying them to their content, which leaves assistive technology without context on their state and targeted content.
**Action:** When implementing collapsible sections or accordions, always ensure toggle buttons include the `aria-expanded` attribute bound to their state and `aria-controls` targeting the section ID.
