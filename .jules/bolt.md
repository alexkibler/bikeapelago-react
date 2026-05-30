## 2024-06-25 - Expensive JSON Parsing in Render Loop
**Learning:** Found synchronous `JSON.parse` operations running on potentially large spatial data (polylines) directly inside the React component render loop in `GameView.tsx`. This causes the main thread to block and results in laggy UI interactions whenever the component re-renders (e.g., state updates not related to the polyline).
**Action:** Always extract and memoize `JSON.parse` and array `.map()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.

## 2026-05-30 - Array Mapping Performance in Render Loops
**Learning:** In React components like RoutePanel, defining derived arrays by calling `.filter()` multiple times sequentially on the same large array source causes redundant allocations and blocks the main thread during render.
**Action:** Replace multiple sequential O(N) operations with a single iteration that categorizes the data, and wrap it in `useMemo` to ensure it only recalcs when the source array actually changes.
