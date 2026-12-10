# Week 2: Persistence

A real Postgres schema, migrations, a repository layer, transactions and integration tests.

How to use this file: tick a day only when every "Done when" item is true. You write all the code and config. Ask your mentor for hints using the ladder in `docs/MENTOR.md`.

- [ ] **D6: Postgres and migrations**
  - **Objective:** Design a multi-tenant schema and manage it with versioned migrations.
  - **Learn (30 min):** Postgres schema design for multi-tenancy, foreign keys and indexes, one migration tool (compare goose and golang-migrate, then pick one).
  - **Build (about 2 h):** Write your own docker-compose file for Postgres using a pgvector-enabled image. Write migrations for tenants, users, collections and documents. Every tenant-owned table carries a tenant id. Add foreign keys and indexes you can justify. Run migrations up and down repeatedly. Write a short ADR for your migration tool choice.
  - **Done when:**
    - Up and down both work repeatedly from an empty database
    - Inspecting the tables in psql shows the constraints you intended
    - ADR-001 exists
  - **Check yourself (answer in LEARNING.md):**
    - Why put the tenant id on every tenant-owned table?
    - What does a composite foreign key including the tenant id protect you from?
    - What did you index and what query does each index serve?

- [ ] **D7: pgx and sqlc**
  - **Objective:** Talk to Postgres safely and keep generated code out of your domain.
  - **Learn (30 min):** pgx connection pooling, sqlc configuration and workflow, context propagation to queries.
  - **Build (about 2 h):** Set up a connection pool from config. Write the SQL queries and configure sqlc to generate the access code (using the generator is fine; writing the queries and config is your job). Wrap the generated code in a repository layer that returns domain types. Map unique-violation errors to your conflict error and no-rows to not-found.
  - **Done when:**
    - Collection create, get, list, update and delete work against a real database
    - The service layer never sees generated types
    - Pool size comes from config
  - **Check yourself (answer in LEARNING.md):**
    - Why not expose generated types to the service layer?
    - How would you choose a pool size?
    - Why should every query take a context?

- [ ] **D8: Transactions, unit of work and document versions**
  - **Objective:** Make multi-step writes atomic without leaking database types upward.
  - **Learn (30 min):** Postgres transaction isolation levels, the unit-of-work pattern, optimistic concurrency.
  - **Build (about 2 h):** Design document versioning: updating a document creates a new version only when the content hash differs. Implement this inside a transaction. Decide how the service layer asks for a transaction without importing pgx.
  - **Done when:**
    - A concurrent test with goroutines writing identical content creates exactly one version
    - A failing step rolls everything back (test it)
    - Service code has no pgx imports
  - **Check yourself (answer in LEARNING.md):**
    - Which isolation level are you relying on and why is it enough?
    - How exactly did you prevent the duplicate-version race?
    - What is the cost of holding a transaction open across a network call?

- [ ] **D9: Pagination, filtering and indexes**
  - **Objective:** List large tables efficiently and prove an index helps.
  - **Learn (30 min):** Keyset (cursor) pagination vs OFFSET, EXPLAIN ANALYZE, composite index column order.
  - **Build (about 2 h):** Implement cursor pagination for listing documents, with filters by collection and status. Capture EXPLAIN ANALYZE output before and after adding an index and record what changed.
  - **Done when:**
    - Paging stays stable while rows are inserted between pages (test it)
    - Your notes show before and after query plans
    - Cursor values are opaque to clients
  - **Check yourself (answer in LEARNING.md):**
    - Why is OFFSET pagination slow and unstable on large tables?
    - How did you decide column order in your index?
    - How do you encode a cursor and why make it opaque?

- [ ] **D10: Integration tests with testcontainers**
  - **Objective:** Run tests against a real database quickly and repeatably.
  - **Learn (30 min):** testcontainers-go, test isolation strategies (truncate, per-test schema, transaction rollback), `TestMain`.
  - **Build (about 2 h):** Build a test harness that starts Postgres once per package, applies your migrations and isolates tests using a strategy you choose. Put integration tests behind a separate make target.
  - **Done when:**
    - `make test-integration` works on a clean machine with Docker
    - Coverage across store and service is at least 70%
    - Tests do not depend on execution order
  - **Check yourself (answer in LEARNING.md):**
    - What are the speed and safety trade-offs between your isolation options?
    - Why separate unit and integration test targets?
    - What would make these tests flaky and how did you avoid it?

- [ ] **Gate:** You can create, list and fetch collections and documents with curl against real Postgres, and integration tests pass.

## Retro

- What worked:
- What was hard:
- Hint levels I needed most:
- Rubric (1-4): correctness __ idiomatic Go __ tests __ operability __ clarity __
