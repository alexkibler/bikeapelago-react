## 2024-06-25 - Expensive JSON Parsing in Render Loop
**Learning:** Found synchronous `JSON.parse` operations running on potentially large spatial data (polylines) directly inside the React component render loop in `GameView.tsx`. This causes the main thread to block and results in laggy UI interactions whenever the component re-renders (e.g., state updates not related to the polyline).
**Action:** Always extract and memoize `JSON.parse` and array `.map()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.

## 2024-08-09 - Multiple array filter passes causing redundant allocations
**Learning:** React components (like `RoutePanel.tsx` and `GameStatsBar.tsx`) iterating over a large array (e.g. `nodes`) multiple times via separate `.filter()` calls to derive grouped data can cause performance hiccups during renders due to redundant O(N) loops and extra memory allocations.
**Action:** When a component requires multiple subsets derived from the same large array, replace the multiple independent `.filter()` or `.reduce()` calls with a single $O(N)$ `for` loop wrapped in a `useMemo` hook to calculate all derived state in one pass.
