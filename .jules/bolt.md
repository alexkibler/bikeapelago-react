## 2024-06-25 - Expensive JSON Parsing in Render Loop
**Learning:** Found synchronous `JSON.parse` operations running on potentially large spatial data (polylines) directly inside the React component render loop in `GameView.tsx`. This causes the main thread to block and results in laggy UI interactions whenever the component re-renders (e.g., state updates not related to the polyline).
**Action:** Always extract and memoize `JSON.parse` and array `.map()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.
## 2024-08-01 - Optimizing Chained Array Operations in Render Loop
**Learning:** Found chained array `.filter().reduce()` operations with array `.includes()` checking on string arrays for every item inside the React component render loop in `InventoryPanel.tsx`. This causes O(N*M) time complexity and unnecessary intermediate arrays upon every re-render.
**Action:** Replace chained array methods with a single-pass memoized loop using `useMemo` and use a `Set` for O(1) lookups to avoid unnecessary calculations and allocations.
