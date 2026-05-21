## 2024-06-25 - Expensive JSON Parsing in Render Loop
**Learning:** Found synchronous `JSON.parse` operations running on potentially large spatial data (polylines) directly inside the React component render loop in `GameView.tsx`. This causes the main thread to block and results in laggy UI interactions whenever the component re-renders (e.g., state updates not related to the polyline).
**Action:** Always extract and memoize `JSON.parse` and array `.map()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.

## 2024-06-25 - React Hook Rules vs Performance
**Learning:** Moving an early return after a `useMemo` hook to satisfy React's Hook rules can actually cause a performance regression by unconditionally executing expensive operations that were previously short-circuited.
**Action:** When an expensive operation only runs when a certain condition is met, consider alternatives to `useMemo` if it requires breaking an early return pattern. It may be better to leave it un-memoized if the early return is taken frequently.
