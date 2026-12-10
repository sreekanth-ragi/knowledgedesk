# Week 8: Hardening and delivery

Adversarial testing, quotas, observability, packaging and a defensible demo.

How to use this file: tick a day only when every "Done when" item is true. You write all the code and config. Ask your mentor for hints using the ladder in `docs/MENTOR.md`.

- [ ] **D36: Prompt injection and access-control leak tests**
  - **Objective:** Test the system the way an attacker would.
  - **Learn (30 min):** Prompt injection patterns, indirect injection through documents, output filtering, ACL testing strategies.
  - **Build (about 2 h):** Plant adversarial instructions inside documents and verify the prompt structure and filtering contain them. Write tests that try to retrieve other tenants' and other groups' chunks through crafted queries and filters.
  - **Done when:**
    - A document telling the model to ignore rules does not change behaviour in your tests
    - No test path returns another tenant's or group's chunks
    - Findings and residual risks are written down
  - **Check yourself (answer in LEARNING.md):**
    - Why can't prompt injection be fully eliminated?
    - Which layer actually protects tenant data?
    - What would you log to detect an attempted leak?

- [ ] **D37: Usage metering and quotas**
  - **Objective:** Account for usage and enforce limits under concurrency.
  - **Learn (30 min):** Atomic counters, quota windows, the HTTP 429 and Retry-After semantics.
  - **Build (about 2 h):** Meter requests, tokens and embeddings per tenant. Enforce quotas with a clear response when exceeded. Make enforcement correct under concurrent requests.
  - **Done when:**
    - A concurrent test cannot exceed the quota
    - Over-quota requests get 429 with Retry-After
    - Usage is queryable per tenant
  - **Check yourself (answer in LEARNING.md):**
    - How did you make check-and-increment atomic?
    - How do you treat in-flight streaming requests that exceed the quota mid-way?
    - Where should metering live so it cannot be bypassed?

- [ ] **D38: Metrics, traces and cost per query**
  - **Objective:** Make the system explain itself in production.
  - **Learn (30 min):** Prometheus RED metrics, OpenTelemetry tracing, cardinality, cost accounting.
  - **Build (about 2 h):** Expose metrics for rate, errors and duration plus domain metrics (tokens, cache hit rate, retrieval latency). Add traces across retrieval and generation. Run Prometheus and Grafana locally through compose and build a dashboard including estimated cost per query.
  - **Done when:**
    - Dashboard shows request rate, error rate, latency and cost per query
    - A single trace spans HTTP, database, embedding and model calls
    - No unbounded label values in metrics
  - **Check yourself (answer in LEARNING.md):**
    - What is metric cardinality and how can tenant ids hurt you?
    - What is the difference between a metric and a trace for debugging?
    - How accurate is your cost estimate?

- [ ] **D39: Container, chart and pipeline**
  - **Objective:** Package and ship the service.
  - **Learn (30 min):** Multi-stage Docker builds, non-root containers, Helm basics, GitHub Actions.
  - **Build (about 2 h):** Write your own Dockerfile (multi-stage, non-root, small), a minimal Helm chart (deployment, service, probes, resource limits) and a CI workflow that tests, lints, scans for vulnerabilities and runs your evaluation gate.
  - **Done when:**
    - Image builds and passes the health check when run
    - `helm lint` and `helm template` succeed
    - CI runs on a branch and fails when the evaluation threshold is not met
  - **Check yourself (answer in LEARNING.md):**
    - Why multi-stage and why non-root?
    - What do readiness and liveness probes each protect against?
    - How does the evaluation gate behave when the model API is down?

- [ ] **D40: Demo, runbook and retrospective**
  - **Objective:** Make the work explainable and defensible.
  - **Learn (30 min):** Architecture communication, runbooks, ADR indexes.
  - **Build (about 2 h):** Write the README with an architecture diagram, a runbook (running, health, dashboards, common failures, re-embedding after a model change, rollback) and an ADR index. Record a five-minute demo. Write the final retrospective and prepare to answer design questions.
  - **Done when:**
    - A newcomer can run the system from the README
    - Runbook covers at least five failure scenarios
    - Retrospective lists what you would redesign
  - **Check yourself (answer in LEARNING.md):**
    - What are the three biggest design decisions and their alternatives?
    - What would break first at ten times the load?
    - What would you build next?

- [ ] **Gate:** A test proves tenant A can never retrieve tenant B's chunks even with a crafted query, a tenant over quota gets HTTP 429, and CI is green.

## Retro

- What worked:
- What was hard:
- Hint levels I needed most:
- Rubric (1-4): correctness __ idiomatic Go __ tests __ operability __ clarity __
