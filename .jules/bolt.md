## 2024-06-25 - Expensive JSON Parsing in Render Loop
**Learning:** Found synchronous `JSON.parse` operations running on potentially large spatial data (polylines) directly inside the React component render loop in `GameView.tsx`. This causes the main thread to block and results in laggy UI interactions whenever the component re-renders (e.g., state updates not related to the polyline).
**Action:** Always extract and memoize `JSON.parse` and array `.map()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.
## 2026-05-31 - Expensive O(N) filtering in RoutePanel render loop
**Learning:** Found multiple `.filter()` operations executing directly in the main render body of `RoutePanel.tsx` (filtering available, checked, and hidden nodes). This causes three redundant O(N) array passes on every component update, even when the node data hasn't changed.
**Action:** Always combine related array subsets into a single loop and memoize the result using `useMemo` with the correct dependency array to prevent unnecessary re-evaluations during unrelated state changes.
