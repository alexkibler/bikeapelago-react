## 2024-06-25 - Expensive JSON Parsing in Render Loop
**Learning:** Found synchronous `JSON.parse` operations running on potentially large spatial data (polylines) directly inside the React component render loop in `GameView.tsx`. This causes the main thread to block and results in laggy UI interactions whenever the component re-renders (e.g., state updates not related to the polyline).
**Action:** Always extract and memoize `JSON.parse` and array `.map()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.

## 2024-05-22 - Memoization of Data Processing in React render loops
**Learning:** React re-renders can be slow when processing arrays containing a lot of items on the main thread, such as array `.filter` followed by `.reduce` to create frequency maps, or just chaining operations inside a render loop.
**Action:** Extract expensive list processing like converting list to frequency map, and list filtering into a `useMemo` hook, ensuring that recalculation is only triggered when dependencies change. This reduces O(n) or multiple chained O(n) array operations down to single O(1) reads for frequency lookups.
