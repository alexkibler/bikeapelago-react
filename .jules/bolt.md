## 2024-06-25 - Expensive JSON Parsing in Render Loop
**Learning:** Found synchronous `JSON.parse` operations running on potentially large spatial data (polylines) directly inside the React component render loop in `GameView.tsx`. This causes the main thread to block and results in laggy UI interactions whenever the component re-renders (e.g., state updates not related to the polyline).
**Action:** Always extract and memoize `JSON.parse` and array `.map()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.

## 2024-07-28 - Unmemoized Category Rendering Blocks Main Thread
**Learning:** Found multiple independent `Array.prototype.filter()` calls for deriving `availableNodes`, `checkedNodes`, and `hiddenNodes` from the same large `nodes` array directly within the render flow of `RoutePanel.tsx`. This caused redundant `O(N)` passes and main thread blocking every time unrelated component state updated.
**Action:** Replace multiple subset `.filter()` operations with a single `O(N)` loop and wrap the logic inside a `useMemo` hook with the source array as the dependency. This guarantees the array operations only re-run when the source data changes, significantly reducing render time.
