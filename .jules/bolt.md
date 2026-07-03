## 2024-06-25 - Expensive JSON Parsing in Render Loop
**Learning:** Found synchronous `JSON.parse` operations running on potentially large spatial data (polylines) directly inside the React component render loop in `GameView.tsx`. This causes the main thread to block and results in laggy UI interactions whenever the component re-renders (e.g., state updates not related to the polyline).
**Action:** Always extract and memoize `JSON.parse` and array `.map()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.

## 2024-07-03 - Chained Array Methods in Render Loop
**Learning:** Found chained array methods like `.filter().reduce()` running on potentially large datasets on every render, along with O(n) `.includes()` checks for excluded items inside the filter.
**Action:** Replaced chained array methods with a single-pass loop wrapped in `useMemo`, and replaced array `.includes()` checks with O(1) `Set.has()` lookups using a constant Set extracted outside the component.
