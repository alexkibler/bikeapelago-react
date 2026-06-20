## 2024-06-25 - Expensive JSON Parsing in Render Loop
**Learning:** Found synchronous `JSON.parse` operations running on potentially large spatial data (polylines) directly inside the React component render loop in `GameView.tsx`. This causes the main thread to block and results in laggy UI interactions whenever the component re-renders (e.g., state updates not related to the polyline).
**Action:** Always extract and memoize `JSON.parse` and array `.map()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.

## 2024-06-25 - Extracted multiple nodes filter into single pass useMemo
**Learning:** Found multiple independent .filter() operations on `nodes` array directly in `RoutePanel.tsx` render loop. This causes redundant array allocations and unnecessary processing every render.
**Action:** Replaced multiple independent `.filter()` passes with a single O(N) loop wrapped in a `useMemo` hook to prevent redundant memory allocations and unnecessary render-blocking.
