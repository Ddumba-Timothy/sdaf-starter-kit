## Linked Specification or Fast-Track (Required)
- **Spec File (or Fast-Track):** `docs/specs/TICKET-ID-short-name.md` *(or `Fast-Track: <30 lines, no DB schema, auth/permissions, or financial math impact` — runs Core Pillars 1–3 only)*
- **Summary of Changes:** <!-- 2–3 bullet points matching the approved spec or Fast-Track scope -->

---

## 6-Point Hostile Review (`hostile-reviewer` Verdict: PASS across all active pillars)

### Always-On Core Pillars
- [ ] **1. Scope, Sibling Paths & Spec Alignment:** Changes strictly match the linked spec; all sibling write/delete/index paths and reused helpers are accounted for; any DB migration includes a `/docs/data-schema/` update.
- [ ] **2. Edge Cases, Failure Paths & Safe Error Handling:** Boundary, zero, negative, and null inputs are validated; failure paths leave retryable marks (not just logs) and return deterministic error envelopes without leaking SQL queries, stack traces, or internal paths.
- [ ] **3. Baseline Security:** Zero hardcoded secrets, SQL/command injection, XSS, unsafe deserialization, or exposed PII/secrets in logs.

### Conditional Risk Pillars *(Mark `[x]` if active and passed, or `N/A` if skipped in spec)*
- [ ] **4. Auth & Tenant Isolation** *(or `N/A`)*: All reads/writes are strictly scoped to session-derived `tenant_id` / `user_id`; RBAC and IDOR protections verified.
- [ ] **5. Financial & Data Integrity** *(or `N/A`)*: All currency, rate, fee, penalty, and score fields use `Decimal` / `BigDecimal` / `NUMERIC(19,4)` (zero `float`/`double`); schema stays in sync.
- [ ] **6. Concurrency, Idempotency & Post-Commit Side Effects** *(or `N/A`)*: State-changing endpoints are protected against duplicate retries (`Idempotency-Key` and/or row locks); search/event/file side effects run strictly after DB commit.

---

## Coverage Ratchet & Memory Compliance
- [ ] **Automated Tests & Coverage Ratchet:** Automated unit/integration tests pass and branch coverage did not decrease (`>= 80%` line / `>= 70%` branch overall; `>= 90%` line / `>= 85%` branch on critical modules & new/changed code).
  - *Measured Line Coverage:* `___%` | *Measured Branch Coverage:* `___%`
- [ ] **Optional:** CSV UAT matrix attached (if requested / client-facing).
- [ ] **Memory Updated & Capped:** `.agents/memory.md` updated with any new architecture decisions or **Dead-End Ledger** entries and kept **`<= 40 lines`**.
