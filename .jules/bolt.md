## 2024-06-25 - Expensive JSON Parsing in Render Loop
**Learning:** Found synchronous `JSON.parse` operations running on potentially large spatial data (polylines) directly inside the React component render loop in `GameView.tsx`. This causes the main thread to block and results in laggy UI interactions whenever the component re-renders (e.g., state updates not related to the polyline).
**Action:** Always extract and memoize `JSON.parse` and array `.map()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.

## 2024-06-25 - Expensive Operations in Render Loops
**Learning:** Found multiple array O(N) operations (.filter, .reduce) in render loops in React components without memoization. Computing multiple subsets or creating frequency maps from large arrays on every render iteration blocks the main thread and causes UI lag.
**Action:** Use a single loop and useMemo hook to cache arrays/objects computations and return it, reducing multiple independent iterations into one pass.
