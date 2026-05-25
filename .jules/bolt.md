## 2024-06-25 - Expensive JSON Parsing in Render Loop
**Learning:** Found synchronous `JSON.parse` operations running on potentially large spatial data (polylines) directly inside the React component render loop in `GameView.tsx`. This causes the main thread to block and results in laggy UI interactions whenever the component re-renders (e.g., state updates not related to the polyline).
**Action:** Always extract and memoize `JSON.parse` and array `.map()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.

## 2026-05-25 - Single-pass Categorization with useMemo
**Learning:** Multiple independent array filters inside React component bodies cause O(N*M) iterations and repeated memory allocations on every re-render, leading to performance bottlenecks when handling large item lists like nodes.
**Action:** Use a single loop inside a useMemo hook to categorize subsets of data in one O(N) pass, reducing overhead.
