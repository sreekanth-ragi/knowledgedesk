# Week 3: Security and multi-tenancy

Authentication, tenant isolation, authorization, API keys, rate limits and an audit trail.

How to use this file: tick a day only when every "Done when" item is true. You write all the code and config. Ask your mentor for hints using the ladder in `docs/MENTOR.md`.

- [ ] **D11: JWT and OIDC verification**
  - **Objective:** Verify tokens correctly and reject every malformed variant.
  - **Learn (30 min):** JWT structure, JWKS, validating issuer, audience, expiry, not-before and algorithm, clock skew. Pick a well-maintained JWT library and read its docs on key handling.
  - **Build (about 2 h):** Write auth middleware that verifies bearer tokens. In your tests, generate your own keys and act as the issuer. Extract subject and tenant from claims and put them in the request context. Reject bad tokens with the error envelope.
  - **Done when:**
    - Tests cover expired, wrong audience, wrong issuer, wrong algorithm, tampered signature and missing token
    - Valid tokens put subject and tenant into context
    - No secret or token ever appears in logs
  - **Check yourself (answer in LEARNING.md):**
    - Why must you never trust the algorithm named in the token header?
    - What is clock skew and how do you handle it?
    - Where do the verification keys come from in production?

- [ ] **D12: Tenant isolation**
  - **Objective:** Make cross-tenant access structurally hard, not just tested.
  - **Learn (30 min):** Application-level scoping vs Postgres row-level security, defence in depth.
  - **Build (about 2 h):** Make every repository method require a tenant scope derived from context. Add Postgres row-level security as a second layer. Write an ADR comparing the two and explaining what you kept.
  - **Done when:**
    - Tests prove cross-tenant read, update and delete all behave as not found
    - It is impossible to call a repository method without a tenant
    - ADR-002 exists
  - **Check yourself (answer in LEARNING.md):**
    - What failure does row-level security catch that app-level scoping cannot?
    - How do connection pools interact with per-request database settings?
    - Why return not-found instead of forbidden for another tenant's data?

- [ ] **D13: RBAC and collection access groups**
  - **Objective:** Keep authorization rules in one testable place.
  - **Learn (30 min):** RBAC vs ABAC, policy functions, least privilege.
  - **Build (about 2 h):** Define roles (admin, editor, viewer) and collection-level access groups. Put the decisions in a policy component you can test without HTTP, then enforce it in the API.
  - **Done when:**
    - Table tests of the policy cover every role and action combination
    - API tests show forbidden and allowed cases
    - Handlers contain no authorization logic of their own
  - **Check yourself (answer in LEARNING.md):**
    - Why keep policy separate from handlers?
    - How do collection groups combine with roles?
    - How would you add a new role safely?

- [ ] **D14: API keys, rate limiting and idempotency**
  - **Objective:** Support service accounts and protect the service from abuse and retries.
  - **Learn (30 min):** Storing credentials hashed, token-bucket rate limiting, idempotency keys.
  - **Build (about 2 h):** Implement API keys: show once, store only a hash, scope to tenant and role. Implement a per-tenant token-bucket limiter yourself using the standard library, then compare it with golang.org/x/time/rate. Implement idempotency keys for create requests.
  - **Done when:**
    - Keys cannot be recovered from the database
    - Limiter test proves bursts and refill behave as designed and is race-free
    - Repeating a POST with the same idempotency key returns the original result and creates nothing new
  - **Check yourself (answer in LEARNING.md):**
    - Why hash API keys and which hash is appropriate?
    - How does a token bucket differ from a fixed window?
    - What should happen when the same idempotency key arrives with a different body?

- [ ] **D15: Audit log and security review**
  - **Objective:** Record who did what and review your own work like an attacker.
  - **Learn (30 min):** STRIDE threat modelling, `govulncheck`, Go native fuzzing.
  - **Build (about 2 h):** Record audit events for security-relevant actions per tenant. Run govulncheck. Write one fuzz test for a validator or parser. Write a one-page threat model.
  - **Done when:**
    - Audit entries are written in the same transaction as the change they describe
    - govulncheck output reviewed and noted
    - A fuzz test exists and has run for at least a few minutes
    - Threat model lists at least five threats with mitigations
  - **Check yourself (answer in LEARNING.md):**
    - Why write the audit record in the same transaction?
    - What did fuzzing find or teach you?
    - Which threat in your model worries you most and why?

- [ ] **Gate:** A test proves tenant A can never read, change or delete tenant B's data through any endpoint.

## Retro

- What worked:
- What was hard:
- Hint levels I needed most:
- Rubric (1-4): correctness __ idiomatic Go __ tests __ operability __ clarity __
