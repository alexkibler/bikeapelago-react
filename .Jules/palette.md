## 2024-03-24 - Accessibility gaps in floating interactive elements
**Learning:** Found that secondary mapping controls (zoom, locate) and floating panels lacked basic ARIA labels despite being primarily icon-driven. This indicates a gap in how accessibility is handled for interactive map overlays compared to standard forms or navigation.
**Action:** When implementing or reviewing new map controls or floating UI overlays (like toasts or side panels), explicitly verify that purely icon-based triggers have semantic `aria-label` attributes configured.

## 2024-03-24 - Accessibility states in custom toggles
**Learning:** Found that custom panel toggle buttons (like those controlling the side panels) were missing explicit `aria-expanded` and `aria-controls` bindings to communicate their active state and target area to assistive tech.
**Action:** When implementing collapsible sections, accordions, side panels, or bottom sheets with toggle buttons, ensure the buttons include the `aria-expanded` attribute dynamically bound to their active/expanded state, along with the `aria-controls` attribute targeting the section ID.
