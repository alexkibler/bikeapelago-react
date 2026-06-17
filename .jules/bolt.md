## 2024-06-25 - Expensive JSON Parsing in Render Loop
**Learning:** Found synchronous `JSON.parse` operations running on potentially large spatial data (polylines) directly inside the React component render loop in `GameView.tsx`. This causes the main thread to block and results in laggy UI interactions whenever the component re-renders (e.g., state updates not related to the polyline).
**Action:** Always extract and memoize `JSON.parse` and array `.map()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.

## 2024-06-17 - Optimize React render performance with single-pass subset derivation
**Learning:** Multiple independent `.filter()` passes on large arrays inside React components cause redundant O(N) traversals and unnecessary memory allocations on every render.
**Action:** Use a single O(N) loop wrapped in `useMemo` to derive multiple array subsets simultaneously, preventing redundant calculations and minimizing garbage collection overhead.
