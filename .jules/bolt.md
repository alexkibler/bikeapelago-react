## 2024-06-25 - Expensive JSON Parsing in Render Loop
**Learning:** Found synchronous `JSON.parse` operations running on potentially large spatial data (polylines) directly inside the React component render loop in `GameView.tsx`. This causes the main thread to block and results in laggy UI interactions whenever the component re-renders (e.g., state updates not related to the polyline).
**Action:** Always extract and memoize `JSON.parse` and array `.map()` transformations of large datasets using `useMemo` so they only recalculate when the source data actually changes.
## 2026-05-18 - Rules of Hooks Violation during Optimization
**Learning:** Found that moving an array '.filter()' operation into a `useMemo` hook in a component with an early return (e.g., `if (!debugMode) return null;`) causes a 'React Hooks must be called in the exact same order in every component render' error if placed *after* the early return.
**Action:** When extracting operations into `useMemo` hooks for performance, ensure the hook declaration is placed at the top level of the component, strictly *before* any conditional returns.
