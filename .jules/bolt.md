## 2024-06-25 - Expensive JSON Parsing in Render Loop
**Learning:** Found synchronous `JSON.parse` operations running on potentially large spatial data (polylines) directly inside the React component render loop in `GameView.tsx`. This causes the main thread to block and results in laggy UI interactions whenever the component re-renders (e.g., state updates not related to the polyline).
**Action:** Always extract and memoize `JSON.parse` and array `.map()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.
## 2025-01-01 - Optimizing multiple subsets generation
**Learning:** Generating multiple subsets of a large array using multiple independent `.filter()` calls creates redundant memory allocations and multiple O(N) passes, blocking the render thread.
**Action:** Replace multiple `.filter()` calls with a single O(N) loop wrapped in a `useMemo` hook.
