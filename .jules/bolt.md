## 2024-06-25 - Expensive JSON Parsing in Render Loop
**Learning:** Found synchronous `JSON.parse` operations running on potentially large spatial data (polylines) directly inside the React component render loop in `GameView.tsx`. This causes the main thread to block and results in laggy UI interactions whenever the component re-renders (e.g., state updates not related to the polyline).
**Action:** Always extract and memoize `JSON.parse` and array `.map()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.
## 2026-06-26 - Array filtering in Render Loop
**Learning:** Found array `.filter()` operations running on potentially large spatial data directly inside the React component render loop in multiple game components. This causes unnecessary recalculations and CPU overhead when components re-render for unrelated state changes.
**Action:** Extracted and memoized the array `.filter()` operations using `useMemo` and replaced multiple passes with a single-pass loop where possible.
