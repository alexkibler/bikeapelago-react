## 2024-06-25 - Expensive JSON Parsing in Render Loop
**Learning:** Found synchronous `JSON.parse` operations running on potentially large spatial data (polylines) directly inside the React component render loop in `GameView.tsx`. This causes the main thread to block and results in laggy UI interactions whenever the component re-renders (e.g., state updates not related to the polyline).
**Action:** Always extract and memoize `JSON.parse` and array `.map()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.
## 2024-07-01 - Single-pass loop with useMemo for multiple array filters
**Learning:** Found multiple `O(n)` array `.filter()` operations on the `nodes` array inside the React component render loop in `RoutePanel.tsx`. This causes unnecessary performance overhead as the array is iterated multiple times on every render.
**Action:** Replace multiple chained or repeated array iterations with a single-pass loop wrapped in `useMemo` to reduce time complexity and avoid unnecessary recalculations.
