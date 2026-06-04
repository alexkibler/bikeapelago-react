## 2024-06-25 - aria-expanded on Stateful Toggle Buttons
**Learning:** Interactive elements that control the visibility of collapsible sections or panels (like sidebars and bottom sheets) require the `aria-expanded` attribute dynamically bound to their active state to ensure screen readers provide accurate contextual feedback.
**Action:** Always add `aria-expanded={isExpanded}` to toggle buttons managing panel or accordion visibility.
