## 2024-05-28 - Generic Controller Data Exposure
**Vulnerability:** Dynamic reflection-based CRUD controllers allowed access to sensitive tables like AspNetUsers and ApiLogs.
**Learning:** Reflection-based data access can easily bypass domain logic and leak sensitive data if not strictly filtered.
**Prevention:** Explicitly block sensitive tables from generic operations using a static blocklist with case-insensitive comparison.
