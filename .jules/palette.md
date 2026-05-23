## 2024-05-23 - Add `aria-expanded` to custom toggle buttons
**Learning:** When building custom collapsible sections (like CategoryHeader in RoutePanel), using just a button with a chevron icon is insufficient for screen readers. They need contextual feedback about the current state.
**Action:** Always add the `aria-expanded` attribute, dynamically bound to the boolean state of the expanded region, to any button that acts as a toggle for a collapsible element.
