# SKILL.md — Repository Engineering & QA Guardrails

> Customize the bracketed sections (`[...]`) during onboarding using [`.agents/prompts/bootstrap.md`](prompts/bootstrap.md).

---

## 1. Tech Stack
- **Language & Runtime:** `[e.g., Python 3.11+ | Java 21 | TypeScript 5.x]`
- **Framework:** `[e.g., FastAPI + Pydantic v2 | Spring Boot 3.x | React + Vite | Angular 18]`
- **Database & Migrations:** `[e.g., PostgreSQL 16 + Alembic / Flyway]`
- **Test Runner:** `[e.g., pytest + pytest-cov + httpx | JUnit 5 | Vitest + Playwright]`

---

## 2. Directory Rules & Standard Layouts
Use strict layer separation and keep documentation in sync with code:
- `docs/specs/` — Approved feature and bugfix specifications (`*.md`).
- `docs/data-schema/` — Living database schema documentation (must stay in sync with migrations).
- `migrations/` — Versioned database migrations only; never mutate production schemas manually.
- Application code follows strict layer separation:
  - **Python (FastAPI):**
    - `app/api/` — thin HTTP routers (request parsing, auth/tenant dependency injection, response serialization)
    - `app/services/` — business logic and transaction boundaries
    - `app/models/` — ORM / DB entities
    - `app/schemas/` — Pydantic DTOs
    - `tests/` — unit, integration, and API tests
  - **Java (Spring Boot):** `controller/`, `service/`, `repository/`, `entity/`, `dto/`, `config/`, `src/test/`.
  - **Frontend (React / Angular):** `src/api/` (typed API clients), `src/components/`, `src/pages/`, `src/schemas/` (schema-validated forms; strict TypeScript with `any` disallowed).
- Keep functions small (`< 40 lines`), single-responsibility, and free of dead code or `TODO` stubs.

---

## 3. System-Completeness & Definition-of-Done Rules
1. **Sibling Callers & Helper Audit:** Before editing any write, delete, or index path, search the entire repository for all sibling callers and read every helper function called.
2. **Post-Commit Side Effects:** Run external side effects (search/index updates, domain events, webhooks, file/folder deletions) strictly **after** the database transaction commits.
3. **Real-DB & Failure-Path Testing:** Test against a real database (not mocks alone) and test **both** failure paths (verifying retryable marks/state, not just logs) and success paths.
4. **Definition-of-Done Checklist:** Before declaring any task done, run a review focused on failure paths and status-change triggers, then output a Definition-of-Done checklist marking each item `MET` or `NOT MET` (with concrete reasons for any `NOT MET` item).

---

## 4. Token Hygiene Rules
- **Surgical File Context:** Read `.agents/SKILL.md` and `.agents/memory.md` first, then inspect only task-relevant files and line ranges rather than scanning the whole repo.
- **Right-Sized Models:** Use fast/lightweight models for trivial edits and lookups; reserve reasoning-heavy models for architecture, security, and hostile reviews.
- **Fresh Sessions Between Tickets:** Start a new or cleared conversation for each ticket to prevent stale context bloat.
- **Opt-In CSV Matrices:** Default to automated unit/integration tests; generate `docs/qa/*.csv` only when explicitly requested.

---

## 5. Security Guardrails (Non-Negotiable)
1. **Zero Hardcoded Secrets:** Never commit API keys, tokens, passwords, or connection strings. Load all secrets from `.env` (local) or Secrets Manager (prod).
2. **Strict Tenant & Ownership Isolation (IDOR Defense):** Every read and write MUST be scoped to the authenticated user's `tenant_id` / `user_id` derived from a verified auth token or session header — **never** trust a `tenant_id` supplied in the request body or URL alone.
3. **Exact Financial & Precision Math:** Always use `Decimal` / `BigDecimal` / `NUMERIC(19,4)` (or exact integer minor units) for currency, fees, penalties, interest rates, and scores. **Never use `float` or `double`.**
4. **Concurrency & Idempotency:** Protect state-changing `POST`/`PUT` financial or workflow endpoints against duplicate retries using `Idempotency-Key` headers and/or row-level locks (`SELECT ... FOR UPDATE`).
5. **Safe Error Handling:** Return clean, deterministic error envelopes with a `request_id`. Never leak SQL queries, stack traces, or internal file paths.
6. **AI Supply-Chain Hygiene:** Use only E&M-approved Tier 1 endpoints for proprietary code/specs. Never route Hub code through unvetted third-party proxy routers.

---

## 6. Test & Verification Commands
- **Default Output (Mandatory):** Automated unit and integration test suites (`pytest`, `JUnit 5`, `Vitest`/`Playwright`) are always required by default.
- **CSV Test Matrix (Opt-In Only):** Do **not** generate `docs/qa/*.csv` test matrices by default. Generate a CSV test matrix only when explicitly requested via `--with-csv`, an explicit prompt request, or for client-facing UAT.

```bash
# Run unit & API tests with line + branch coverage (Python example)
pytest --cov=app --cov-branch --cov-report=term-missing

# Lint & format check
ruff check . && ruff format --check .

# Pre-commit security & quality gates
pre-commit run --all-files
```
