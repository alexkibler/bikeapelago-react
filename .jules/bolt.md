## 2024-06-25 - Expensive JSON Parsing in Render Loop
**Learning:** Found synchronous `JSON.parse` operations running on potentially large spatial data (polylines) directly inside the React component render loop in `GameView.tsx`. This causes the main thread to block and results in laggy UI interactions whenever the component re-renders (e.g., state updates not related to the polyline).
**Action:** Always extract and memoize `JSON.parse` and array `.map()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.
## 2024-06-25 - Expensive array operations in Render Loop
**Learning:** Repeated .filter() and .reduce() operations on large arrays (like receivedItems) within the render loop can cause performance degradation by forcing O(N) operations on every component update.
**Action:** Use useMemo to cache derived data arrays and compute frequency maps in a single pass instead of multiple independent filter operations to reduce repeated expensive computations.
