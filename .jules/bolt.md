## 2024-06-25 - Expensive JSON Parsing in Render Loop
**Learning:** Found synchronous `JSON.parse` operations running on potentially large spatial data (polylines) directly inside the React component render loop in `GameView.tsx`. This causes the main thread to block and results in laggy UI interactions whenever the component re-renders (e.g., state updates not related to the polyline).
**Action:** Always extract and memoize `JSON.parse` and array `.map()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.

## 2024-05-29 - O(N) Array Operations in Render Loop
**Learning:** Found multiple independent `Array.filter()` calls (O(N) operations) running unconditionally inside the `RoutePanel.tsx` component render loop. These operations evaluate large arrays of nodes to categorize them into subsets. Since they were not memoized, they re-ran on every render (even unrelated ones like toggling a category panel), unnecessarily consuming CPU cycles.
**Action:** Always group related array subset extractions into a single O(N) loop and wrap the computation in `useMemo` so it only recalculates when the source array actually changes.
