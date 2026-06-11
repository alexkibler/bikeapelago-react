## 2025-06-11 - Adding Contextual aria-labels and titles to Disabled Game Action Buttons
**Learning:** Icon-only or state-dependent buttons (like the Detour or Drone actions in Inventory) lack clear context when disabled. Adding explicit `aria-label`s and `title`s based on their specific error state significantly improves accessibility and usability, particularly for screen readers and users trying to understand why an action is unavailable.
**Action:** Always provide state-specific reasoning in `aria-label`s and `title`s when disabling primary action buttons in complex interfaces.
