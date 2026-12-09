# AGENTS.md — E&M Hub SDAF v1.1 Entrypoint

> **Mandatory Protocol:** Every AI coding agent (Antigravity, Claude Code, Cursor, GitHub Copilot) operating in this repository MUST follow these rules without exception.

---

## 1. Read Context First (Surgical Context)
Before reading, editing, or generating any code:
1. Read [`.agents/SKILL.md`](.agents/SKILL.md) for stack conventions, directory boundaries, and security guardrails.
2. Read [`.agents/memory.md`](.agents/memory.md) for active architecture decisions and the **Dead-End Ledger** so you never repeat a confirmed failure.
3. **Surgical Context Only:** Inspect only task-relevant files and targeted symbols—never scan or dump the full repository into context.

## 2. Spec-First Law (Zero Vibe Coding)
- **No implementation code without an approved specification** in `docs/specs/` (capped at **`<= 80 lines`** per spec file `docs/specs/*.spec.md`).
- Every new feature or bugfix starts by copying [`docs/specs/SPEC_TEMPLATE.md`](docs/specs/SPEC_TEMPLATE.md) into `docs/specs/<TICKET-ID>-<short-name>.md`.
- **Lightweight Fast-Track:** Trivial UI, copy, or single-file fixes under **30 lines** that do NOT touch DB schemas, auth, permissions, or financial math may skip formal `docs/specs/*.spec.md` authoring and run **Core Pillars 1–3 only**.
- When drafting a new spec from `SPEC_TEMPLATE.md`, automatically evaluate and pre-check the applicable Risk Profile boxes based on the feature scope so the developer only needs to review and approve.
- If a requested change contradicts or extends beyond the linked spec, **stop and ask** before writing code.

## 3. System-Completeness & Verification Rules
- **Sibling Callers & Helper Audit:** Before editing any write, delete, or index path, search the entire repository for sibling callers and read every helper called.
- **Post-Commit Side Effects:** Run external side effects (search/index updates, domain events, file deletions) strictly **after** the database transaction commits.
- **Real-DB & Failure-Path Testing:** Test against a real database (not mocks alone) and test both failure paths (ensuring retryable state/marks, not just logs) and success paths.
- **Automated Tests Mandatory / CSV Matrix Opt-In:** Automated unit and integration tests (`PyTest`, `JUnit 5`, `Vitest`/`Playwright`) are **always required by default**. A CSV test matrix (`docs/qa/*.csv`) is **strictly opt-in** — generate it ONLY when explicitly requested by the developer/QA or required for client UAT.
- **Definition-of-Done Checklist:** Before declaring done, run a review focused on failure paths and status-change triggers, then output a Definition-of-Done checklist marking each item `MET` or `NOT MET` (with reasons if `NOT MET`).

## 4. Mandatory Hostile Review Gate
- Before opening any Pull Request / Merge Request, you **MUST** invoke the `hostile-reviewer` subagent (defined in [`.agents/agents/hostile-reviewer.md`](.agents/agents/hostile-reviewer.md)) against your diff and linked spec.
- The 6-Point Hostile Review uses two tiers:
  - **Always-On Core Pillars:** `1. Scope, Sibling Paths & Spec Alignment`, `2. Edge Cases, Failure Paths & Safe Error Handling`, `3. Baseline Security`.
  - **Conditional Risk Pillars (activated by spec checkboxes):** `4. Auth & Tenant Isolation`, `5. Financial & Data Integrity`, `6. Concurrency, Idempotency & Post-Commit Side Effects`.
- A PR cannot be opened until `hostile-reviewer` returns **`VERDICT: PASS` across all active pillars**.
- Never append `Co-Authored-By` trailers or AI attribution footers to git commits or PR descriptions.

## 5. Persistent Memory & Dead-End Ledger
- **Strict Line Cap (`<= 40 lines`):** Keep [`.agents/memory.md`](.agents/memory.md) at or below **40 lines** at all times; prune or condense resolved entries before adding new ones.
- Whenever you encounter a non-obvious bug, environmental quirk, or failed approach, record it immediately in the **Dead-End Ledger** inside [`.agents/memory.md`](.agents/memory.md).
- Log meaningful architectural choices in the **Architecture Decisions Log** in the same file.

## 6. Coverage Ratchet Rule
- **Branch coverage must only go up, never down.**
- Minimum gates per E&M Hub SDAF v1.1:
  - **Whole Repository:** `>= 80%` line coverage, `>= 70%` branch coverage.
  - **Critical Modules** (payments, financial math, auth, tenant isolation) & **New/Changed Code:** `>= 90%` line coverage, `>= 85%` branch coverage.
  - **Legacy Repositories (< 80%):** Baseline is locked; overall coverage ratchets up by `+5%` per sprint and all new/changed code must still meet `>= 90%` line / `>= 85%` branch.
