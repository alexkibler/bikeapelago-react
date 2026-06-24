## 2024-06-25 - Expensive JSON Parsing in Render Loop
**Learning:** Found synchronous `JSON.parse` operations running on potentially large spatial data (polylines) directly inside the React component render loop in `GameView.tsx`. This causes the main thread to block and results in laggy UI interactions whenever the component re-renders (e.g., state updates not related to the polyline).
**Action:** Always extract and memoize `JSON.parse` and array `.map()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.

## 2026-06-24 - Single-pass useMemo optimization for large arrays
**Learning:** Replacing multiple consecutive array .filter() calls with a single-pass loop wrapped in useMemo avoids redundant O(N) traversals and unnecessary memory allocations during React render loops, significantly improving performance for large data structures like map nodes.
**Action:** Use a single-pass loop inside useMemo instead of chaining or repeating array filter/reduce methods for large collections.
