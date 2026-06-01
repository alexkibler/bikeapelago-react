## 2024-06-25 - Expensive JSON Parsing in Render Loop
**Learning:** Found synchronous `JSON.parse` operations running on potentially large spatial data (polylines) directly inside the React component render loop in `GameView.tsx`. This causes the main thread to block and results in laggy UI interactions whenever the component re-renders (e.g., state updates not related to the polyline).
**Action:** Always extract and memoize `JSON.parse` and array `.map()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.

## 2026-06-01 - Single Pass Optimization for Node Filtering
**Learning:** Found multiple independent .filter() calls iterating over the nodes array in the render loop of RoutePanel.tsx, which leads to redundant O(N) operations. Combining them into a single loop reduces computational overhead.
**Action:** Always combine multiple array iterations over the same dataset into a single pass and wrap the result in useMemo when possible.
