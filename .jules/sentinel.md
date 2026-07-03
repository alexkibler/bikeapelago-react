## 2025-04-12 - Fix Hardcoded JWT Secret Fallback
**Vulnerability:** A hardcoded secret (`"your-secret-key-at-least-32-chars-long"`) was being used as a fallback for generating and validating JSON Web Tokens (JWT) if the environment variable was missing.
**Learning:** Even though `Program.cs` properly checked for the presence of `JWT_KEY` during application startup and threw an error, the `EfCoreUserRepository.cs` component duplicated the key retrieval logic and included an insecure fallback. This could lead to a scenario where, if validation was somehow bypassed or testing code loaded this repository directly without validation, the application would securely fall back to a known hardcoded key, exposing tokens to attackers.
**Prevention:** Centralize secret validation or ensure all components that retrieve sensitive configuration values throw an exception explicitly when the configuration is missing, rather than providing an insecure fallback.

## 2024-05-18 - Fix IDOR in SessionsController
**Vulnerability:** The `GetSession` and `UpdateSession` endpoints in `api/Controllers/SessionsController.cs` retrieved and updated game sessions based solely on the provided session ID without verifying that the session belonged to the authenticated user. This allowed any authenticated user to view or modify any other user's sessions (Insecure Direct Object Reference).
**Learning:** Even if an endpoint uses a randomized ID (like a UUID), access control checks must be explicitly enforced to ensure the resource owner matches the requester. The presence of authentication is not the same as authorization. Additionally, authentication context should always be extracted using standard framework middleware (like `[Authorize]` and `User.FindFirstValue`) rather than manually parsing HTTP headers within the controller.
**Prevention:** Always secure user-specific endpoints with the `[Authorize]` attribute, extract the authenticated user's ID via `User.FindFirstValue(ClaimTypes.NameIdentifier)`, and verify resource ownership (e.g., `if (session.UserId != userId) return Forbid();`) before allowing read or write operations.

## 2026-04-27 - Fix Exposed JWT in Error Logs
**Vulnerability:** The error logging middleware (`ErrorLoggingMiddleware.cs`) was recording the raw `Authorization` header directly into the database (`ApiLogs` table). This meant that whenever a client or server error occurred, the plaintext JWT was stored, exposing active user sessions to anyone with database access.
**Learning:** Logging entire HTTP headers without redaction often leads to the exposure of sensitive credentials, such as Bearer tokens, cookies, or API keys.
**Prevention:** Always sanitize or selectively redact sensitive HTTP headers (especially `Authorization` and `Cookie`) before logging them to persistent storage.

## 2025-07-03 - Block Access to Sensitive Tables in Dynamic CRUD Controller
**Vulnerability:** The GenericDataController allowed access to arbitrary database tables via reflection, including sensitive tables like Identity tables (AspNetUsers) and ApiLogs, exposing them to potentially unauthorized data manipulation or data exposure if an admin account was compromised.
**Learning:** Dynamic reflection-based endpoints that interact directly with DbSets provide too much flexibility. While useful for rapid administration, they bypass application-layer constraints and can inadvertently expose system internals or sensitive tables.
**Prevention:** When exposing dynamic reflection-based CRUD controllers in ASP.NET Core (e.g., using EF Core), explicitly block access to sensitive tables like identity and logs across all operations using a static blocklist and case-insensitive string comparison.
