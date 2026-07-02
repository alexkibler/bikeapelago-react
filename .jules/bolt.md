## 2024-06-25 - Expensive JSON Parsing in Render Loop
**Learning:** Found synchronous `JSON.parse` operations running on potentially large spatial data (polylines) directly inside the React component render loop in `GameView.tsx`. This causes the main thread to block and results in laggy UI interactions whenever the component re-renders (e.g., state updates not related to the polyline).
**Action:** Always extract and memoize `JSON.parse` and array `.map()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.

## 2024-07-25 - Unmemoized Array Filtering in Render
**Learning:** The RoutePanel was iterating through the entire `nodes` array 3 times (Available, Checked, Hidden) on every render, even when irrelevant state changed. With a large number of nodes, this O(N) operation blocks the main thread.
**Action:** Use `useMemo` to cache derived filtered state when the source dataset is large, recalculating only when the array itself changes.
