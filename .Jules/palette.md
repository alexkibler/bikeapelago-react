## 2024-03-24 - Accessibility gaps in floating interactive elements
**Learning:** Found that secondary mapping controls (zoom, locate) and floating panels lacked basic ARIA labels despite being primarily icon-driven. This indicates a gap in how accessibility is handled for interactive map overlays compared to standard forms or navigation.
**Action:** When implementing or reviewing new map controls or floating UI overlays (like toasts or side panels), explicitly verify that purely icon-based triggers have semantic `aria-label` attributes configured.

## 2024-03-24 - Side panel accessibility toggle states
**Learning:** Found that the side panel toggle buttons in the Sidebar and BottomNav components lacked `aria-expanded` and `aria-controls` attributes, which are crucial for screen readers to understand the state and relationship of collapsible UI elements.
**Action:** When implementing or reviewing new side panels or bottom sheets, ensure toggle buttons include the `aria-expanded` attribute bound to their active state, and `aria-controls` targeting the panel ID.
