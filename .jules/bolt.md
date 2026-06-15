## 2024-06-25 - Expensive JSON Parsing in Render Loop
**Learning:** Found synchronous `JSON.parse` operations running on potentially large spatial data (polylines) directly inside the React component render loop in `GameView.tsx`. This causes the main thread to block and results in laggy UI interactions whenever the component re-renders (e.g., state updates not related to the polyline).
**Action:** Always extract and memoize `JSON.parse` and array `.map()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.

## 2024-06-25 - Redundant Array Traversals in Render Loop
**Learning:** Multiple independent array `.filter()` calls on the same dataset inside the render loop cause redundant O(N) iterations and unnecessary memory allocations on every render.
**Action:** Combine multiple array filters into a single pass and memoize the result using `useMemo` to prevent unnecessary re-computations and optimize rendering performance.
