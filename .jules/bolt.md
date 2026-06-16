## 2024-06-25 - Expensive JSON Parsing in Render Loop
**Learning:** Found synchronous `JSON.parse` operations running on potentially large spatial data (polylines) directly inside the React component render loop in `GameView.tsx`. This causes the main thread to block and results in laggy UI interactions whenever the component re-renders (e.g., state updates not related to the polyline).
**Action:** Always extract and memoize `JSON.parse` and array `.map()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.
## 2024-06-26 - O(N*M) Array Filtering in Render Loops
**Learning:** Found multiple independent `.filter().length` calls and chained `.filter().reduce()` operations inside `InventoryPanel.tsx` that ran on every render cycle, causing O(N*M) complexity for state derivations.
**Action:** Replace redundant array filtering with a single-pass loop wrapped in `useMemo`, and replace `.includes()` checks with O(1) `Set.has()` lookups to prevent redundant memory allocations and render-blocking.
