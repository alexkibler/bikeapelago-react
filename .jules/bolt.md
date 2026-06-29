## 2024-06-25 - Expensive JSON Parsing in Render Loop
**Learning:** Found synchronous `JSON.parse` operations running on potentially large spatial data (polylines) directly inside the React component render loop in `GameView.tsx`. This causes the main thread to block and results in laggy UI interactions whenever the component re-renders (e.g., state updates not related to the polyline).
**Action:** Always extract and memoize `JSON.parse` and array `.map()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.
## 2024-06-29 - Optimize InventoryPanel Render Loop
**Learning:** In the React component 'InventoryPanel', multiple chained '.filter()' and '.reduce()' operations on a large 'receivedItems' array inside the render body caused redundant O(N) traversals on every render, leading to potential stuttering.
**Action:** Always combine multi-pass array operations into a single-pass loop wrapped in 'useMemo' for large datasets, and use O(1) lookups like Sets and Hash Maps for membership and frequency checks to optimize the render loop.
