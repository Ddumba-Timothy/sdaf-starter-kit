# memory.md — Persistent Project Memory & Dead-End Ledger

> **Agent Instruction:** Read this file at the start of every session before writing code. **STRICT CAP: Keep this file `<= 40 lines`** (prune or archive stale entries when adding new ones) to preserve context window tokens. Update whenever an architectural decision is made or a non-obvious failure is resolved.

---

## Architecture Decisions Log

| Date | Decision | Rationale | Scope / Owner |
| :--- | :--- | :--- | :--- |
| 2026-11-25 | Adopt E&M Hub SDAF v1.1 harness (`AGENTS.md`, `.agents/`, `docs/specs/`) | Enforce spec-first delivery, 6-point hostile review, system-completeness checks, and branch coverage ratchet across all AI-assisted tickets. | Repo-wide / QA & Engineering |

---

## Dead-End Ledger (Confirmed Failures — Do Not Retry)

| Date | Attempted Approach | Why It Failed | Rule Going Forward |
| :--- | :--- | :--- | :--- |
| 2026-11-25 | `[EXAMPLE - DELETE AFTER ONBOARDING]` Used Python `float` for UGX unit price × quantity totals in FastAPI Pydantic models (`demo/app.py`) | Binary floating-point drift (e.g., `19.99 * 3 = 59.970000000000006`) caused ledger reconciliation mismatches and failed financial audit checks. | Always use `decimal.Decimal` (or exact integer minor units) with `NUMERIC(19,4)` in schemas, models, and calculations, quantized with `ROUND_HALF_UP`. Never use `float` for money. |
| 2026-11-25 | Ignored `X-Tenant-ID` header and persisted client-supplied `payload.tenant_id` in `demo/app.py` (`POST /sales`) | Created a critical IDOR vulnerability allowing any caller to write sales records under another tenant's ID; flagged by `hostile-reviewer` against `001-record-sale.md`. | Always require and validate `X-Tenant-ID` (return `401` if missing/blank, `403` if mismatched with payload `tenant_id`) and persist only the verified `auth_tenant_id`. |
