## 2024-06-25 - Expensive JSON Parsing in Render Loop
**Learning:** Found synchronous `JSON.parse` operations running on potentially large spatial data (polylines) directly inside the React component render loop in `GameView.tsx`. This causes the main thread to block and results in laggy UI interactions whenever the component re-renders (e.g., state updates not related to the polyline).
**Action:** Always extract and memoize `JSON.parse` and array `.map()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.

## 2024-06-25 - Redundant Array Traversals in Render Loop
**Learning:** Found multiple independent `.filter()` operations running on potentially large node/item arrays directly inside React component render loops (`RoutePanel.tsx`, `GameStatsBar.tsx`). This causes redundant O(N) traversals and unnecessary allocations on every re-render.
**Action:** Always combine multiple array filtering operations into a single O(N) loop and wrap it in `useMemo` to prevent recalculating derived state when the source arrays haven't changed.
