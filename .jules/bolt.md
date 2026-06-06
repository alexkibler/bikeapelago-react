## 2024-06-25 - Expensive JSON Parsing in Render Loop
**Learning:** Found synchronous `JSON.parse` operations running on potentially large spatial data (polylines) directly inside the React component render loop in `GameView.tsx`. This causes the main thread to block and results in laggy UI interactions whenever the component re-renders (e.g., state updates not related to the polyline).
**Action:** Always extract and memoize `JSON.parse` and array `.map()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.

## 2024-06-06 - Optimize array filtering during render
**Learning:** In React components, calling O(N) array operations like `.filter()` repeatedly inside the component body can cause significant performance degradation when deriving multiple subsets from a large array.
**Action:** Replace multiple independent `.filter()` passes with a single O(N) loop wrapped in a `useMemo` hook to compute cached frequency maps or subsets in a single pass.
