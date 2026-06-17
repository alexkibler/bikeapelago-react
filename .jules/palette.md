## 2024-06-17 - Dynamic Side Panel Toggle Accessibility
**Learning:** When implementing collapsible sections like side panels with independent global navigation toggle buttons, screen readers require explicit contextual links using `aria-controls` targeting the panel ID and `aria-expanded` dynamically bound to the panel's state to communicate whether the panel is open or closed.
**Action:** Always pair `aria-expanded` with `aria-controls` on toggle buttons that control separate component panels to ensure proper feedback for assistive technologies.
