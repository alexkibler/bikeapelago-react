## 2026-05-29 - Adding dynamic titles to conditionally disabled icon buttons
**Learning:** Icon-only buttons that are conditionally disabled (e.g., waiting for network connection or empty input) need both an aria-label for general accessibility and a dynamic title attribute to explain *why* they are disabled to sighted users, reducing confusion.
**Action:** Whenever implementing a disabled state on an interactive element, especially an icon-only one, ensure a dynamic title or tooltip is provided to clarify the required state for activation.
