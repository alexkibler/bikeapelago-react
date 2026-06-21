## 2024-06-25 - Expensive JSON Parsing in Render Loop
**Learning:** Found synchronous `JSON.parse` operations running on potentially large spatial data (polylines) directly inside the React component render loop in `GameView.tsx`. This causes the main thread to block and results in laggy UI interactions whenever the component re-renders (e.g., state updates not related to the polyline).
**Action:** Always extract and memoize `JSON.parse` and array `.map()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.
## 2024-06-25 - Expensive Filter in Render Loop
**Learning:** Found multiple independent `.filter()` passes inside the React component render loop in components like `RoutePanel.tsx` and `GameStatsBar.tsx`. This causes redundant memory allocations and unnecessary render-blocking.
**Action:** Replace chained array methods or multiple `.filter()` passes with a single O(N) loop wrapped in `useMemo` to prevent redundant memory allocations and improve React render performance.
## 2024-06-25 - UseMemo Hook Before Early Return
**Learning:** Found that moving an expensive `.filter()` calculation above an early return to satisfy the Rules of Hooks for `useMemo` introduced a performance regression for non-debug users.
**Action:** Reverted the use of `useMemo` in `DebugBanner.tsx` and kept the calculation below the early return since it only impacts debug users.
