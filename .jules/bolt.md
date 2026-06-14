## 2024-06-25 - Expensive JSON Parsing in Render Loop
**Learning:** Found synchronous `JSON.parse` operations running on potentially large spatial data (polylines) directly inside the React component render loop in `GameView.tsx`. This causes the main thread to block and results in laggy UI interactions whenever the component re-renders (e.g., state updates not related to the polyline).
**Action:** Always extract and memoize `JSON.parse` and array `.map()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.
## 2024-10-24 - Optimizing multiple subset derivations
**Learning:** In React components that derive multiple different subsets from the same large array, using independent `.filter()` calls causes redundant memory allocations and O(N * number_of_subsets) iterations on every render.
**Action:** Replace multiple `.filter()` passes with a single O(N) loop wrapped in `useMemo`.
