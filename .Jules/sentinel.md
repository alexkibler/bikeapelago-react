## 2024-06-24 - Dynamic CRUD Reflection Vulnerability
**Vulnerability:** The \`GenericDataController\` exposed all database tables to admins, including highly sensitive Identity and Log tables, via dynamic EF Core reflection.
**Learning:** Admin endpoints designed for convenience (e.g., generic CRUD) can inadvertently become privilege escalation vectors or expose sensitive secrets if not restricted.
**Prevention:** Implement a strict, case-insensitive blocklist (or allowlist) for reflection-based table access, explicitly denying operations on identity, role, and audit/log tables.
