## 2024-06-15 - Add ARIA attributes to side panel toggles
**Learning:** When implementing side panels with toggle buttons, the buttons must include the `aria-expanded` attribute dynamically bound to their active/expanded state, along with the `aria-controls` attribute targeting the panel ID, to provide proper contextual feedback to assistive technologies.
**Action:** Always verify that toggle buttons for collapsible sections include both `aria-expanded` and `aria-controls` pointing to the ID of the controlled container.
