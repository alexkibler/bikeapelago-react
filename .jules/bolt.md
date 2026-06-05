## 2024-06-25 - Expensive JSON Parsing in Render Loop
**Learning:** Found synchronous `JSON.parse` operations running on potentially large spatial data (polylines) directly inside the React component render loop in `GameView.tsx`. This causes the main thread to block and results in laggy UI interactions whenever the component re-renders (e.g., state updates not related to the polyline).
**Action:** Always extract and memoize `JSON.parse` and array `.map()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.

## 2024-06-05 - RoutePanel Node Filtering Optimization
**Learning:** When deriving multiple subsets from a large array (like MapNodes), running multiple independent `.filter()` passes on every render blocks the main thread and causes redundant memory allocations.
**Action:** Use a single O(N) loop wrapped in `useMemo` to compute and cache all subsets simultaneously, preventing unnecessary re-calculations on re-renders.
