## 2026-05-19 - Added Accessibility Attributes to Icon-only Buttons
**Learning:** Found multiple instances where icon-only action buttons (e.g., chat send, file upload) lacked `aria-label` attributes and tooltips, causing accessibility issues and limiting user feedback when elements are disabled.
**Action:** Ensure that all icon-only buttons receive an `aria-label` for screen readers and a `title` attribute for hover tooltips. Specifically, dynamically update the `title` to explain why a button is disabled, giving users clear context rather than a silent failure.
