## 2024-03-24 - Accessibility gaps in floating interactive elements
**Learning:** Found that secondary mapping controls (zoom, locate) and floating panels lacked basic ARIA labels despite being primarily icon-driven. This indicates a gap in how accessibility is handled for interactive map overlays compared to standard forms or navigation.
**Action:** When implementing or reviewing new map controls or floating UI overlays (like toasts or side panels), explicitly verify that purely icon-based triggers have semantic `aria-label` attributes configured.

## 2024-05-24 - Dynamic ARIA Attributes for Toggle Panels
**Learning:** Toggle buttons for side panels or bottom sheets often lack structural connection to the content they control, leaving screen reader users without context about whether the panel is currently open or what section of the page they control.
**Action:** Always include `aria-expanded` dynamically bound to the open state, and `aria-controls` pointing to the panel ID, on all sidebar/bottom sheet toggle buttons.
