## 2026-06-05 - Adding aria-expanded to Side Panels & Accordions
**Learning:** When implementing collapsible sections, accordions, side panels, or bottom sheets with toggle buttons in React, the `aria-expanded` attribute must be dynamically bound to their active/expanded state to provide proper contextual feedback to screen readers.
**Action:** Ensure all toggleable UI elements pair their visual state changes with the corresponding `aria-expanded={isActive}` attribute to maintain full accessibility.
