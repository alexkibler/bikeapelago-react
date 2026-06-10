## 2024-06-25 - Expensive JSON Parsing in Render Loop
**Learning:** Found synchronous `JSON.parse` operations running on potentially large spatial data (polylines) directly inside the React component render loop in `GameView.tsx`. This causes the main thread to block and results in laggy UI interactions whenever the component re-renders (e.g., state updates not related to the polyline).
**Action:** Always extract and memoize `JSON.parse` and array `.map()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.

## 2024-06-25 - Redundant Array Filtering in Render Loop
**Learning:** Found multiple independent `.filter()` passes on the same potentially large array (`nodes`) directly inside the React component render loop in `RoutePanel.tsx`. This causes redundant memory allocations and unnecessary render-blocking.
**Action:** Always extract and memoize multiple independent passes on the same dataset into a single O(N) pass using `useMemo`.
