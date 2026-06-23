## 2024-06-25 - Expensive JSON Parsing in Render Loop
**Learning:** Found synchronous `JSON.parse` operations running on potentially large spatial data (polylines) directly inside the React component render loop in `GameView.tsx`. This causes the main thread to block and results in laggy UI interactions whenever the component re-renders (e.g., state updates not related to the polyline).
**Action:** Always extract and memoize `JSON.parse` and array `.map()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.
## 2024-06-25 - Expensive array filtering and mapping in Render Loop
**Learning:** Found array `.filter().reduce()` operations running directly inside the React component render loop in `InventoryPanel.tsx` and `RoutePanel.tsx`. This causes the main thread to perform unnecessary work and results in laggy UI interactions whenever the component re-renders.
**Action:** Always extract and memoize array `.filter()` and `.reduce()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.
