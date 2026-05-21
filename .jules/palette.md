## 2024-05-18 - Dynamically bind aria-expanded for screen readers
**Learning:** When implementing collapsible side panels or bottom sheets with toggle buttons, ensure the buttons include the `aria-expanded` attribute dynamically bound to their active/expanded state. This ensures proper contextual feedback is provided to assistive technologies and prevents screen readers from being confused about whether a panel is currently open or closed.
**Action:** Next time, remember to add `aria-expanded={isActive}` to any button that toggles visibility of another UI section.
