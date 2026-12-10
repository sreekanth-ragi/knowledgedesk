# Week 4: Source connectors and concurrency

Pull documents from folders, git repos and websites concurrently, politely and reliably.

How to use this file: tick a day only when every "Done when" item is true. You write all the code and config. Ask your mentor for hints using the ladder in `docs/MENTOR.md`.

- [ ] **D16: Connector interface and folder connector**
  - **Objective:** Design an abstraction before writing implementations.
  - **Learn (30 min):** Interface design in Go (small interfaces), `io/fs`, file hashing.
  - **Build (about 2 h):** Design the connector abstraction yourself: what a source must be able to list and fetch, and how change detection works. Implement a local folder connector and an upload path. Detect changes by content hash.
  - **Done when:**
    - Unit tests with a temporary directory
    - A second sync of unchanged files reports no changes
    - The interface has at most a few methods and you can justify each
  - **Check yourself (answer in LEARNING.md):**
    - Why keep the interface small?
    - What does your abstraction hide that the git and web connectors will differ on?
    - How do you detect deleted files?

- [ ] **D17: Git connector and a bounded worker pool**
  - **Objective:** Use concurrency with limits and cancellation.
  - **Learn (30 min):** `errgroup`, bounded concurrency patterns, `os/exec` vs a pure-Go git library (decide and justify in an ADR).
  - **Build (about 2 h):** Implement a connector that shallow-clones a public docs repository and finds markdown files. Process files with a worker pool whose size is configurable. Enforce file size limits. Cancelling the context must stop everything promptly.
  - **Done when:**
    - Pool size is respected under test
    - Cancelling mid-run leaves no goroutines behind
    - Large or binary files are skipped with a logged reason
  - **Check yourself (answer in LEARNING.md):**
    - How does errgroup propagate failure and cancellation?
    - What happens to results already produced when one worker fails?
    - Why bound concurrency at all?

- [ ] **D18: Polite web crawler with resilience**
  - **Objective:** Handle slow, flaky and hostile servers.
  - **Learn (30 min):** robots.txt, sitemap format, exponential backoff with jitter, circuit breakers, per-host rate limiting.
  - **Build (about 2 h):** Build a sitemap-driven crawler. Honour robots.txt, use a clear user agent, rate limit per host, retry with backoff and jitter, and open a circuit after repeated failures. Cap response size and check content types. Test with httptest servers that misbehave.
  - **Done when:**
    - Tests simulate timeouts, 429, 500, truncated bodies and huge bodies
    - Retries use jitter and have a maximum
    - Circuit breaker opens and recovers (test the state machine)
  - **Check yourself (answer in LEARNING.md):**
    - Why add jitter to backoff?
    - How does a circuit breaker differ from a retry?
    - What are the risks of crawling and how did you reduce them?

- [ ] **D19: Transactional outbox**
  - **Objective:** Make events reliable without distributed transactions.
  - **Learn (30 min):** The outbox pattern, `SELECT ... FOR UPDATE SKIP LOCKED`, at-least-once delivery, idempotent consumers.
  - **Build (about 2 h):** Add an outbox table. Write the outbox row in the same transaction as the document change. Build a publisher worker that claims rows safely with several workers running. Make consumers idempotent.
  - **Done when:**
    - Killing the publisher mid-run loses nothing
    - Two publishers never process the same row simultaneously
    - Duplicate delivery does no harm (test it)
  - **Check yourself (answer in LEARNING.md):**
    - Why can't you just publish after committing?
    - What does SKIP LOCKED give you?
    - Where do you draw the line between at-least-once and exactly-once?

- [ ] **D20: Race detector, leaks and profiling**
  - **Objective:** Prove your concurrent code is sound and find its bottlenecks.
  - **Learn (30 min):** `go test -race`, goroutine leak detection (goleak), pprof for CPU, heap and goroutines.
  - **Build (about 2 h):** Run everything under the race detector. Add leak checks to concurrent tests. Profile the crawler under load and record findings. Write your retry and failure model as a short document.
  - **Done when:**
    - `go test -race ./...` is clean
    - Leak checks pass
    - Notes include at least one profile you read and one change it led to
    - Failure model document exists
  - **Check yourself (answer in LEARNING.md):**
    - What does a goroutine leak look like in pprof?
    - What did your profile reveal that you did not expect?
    - How do you decide retry limits?

- [ ] **Gate:** A connector re-syncs a public docs repository without reprocessing unchanged files, and the race detector is clean.

## Retro

- What worked:
- What was hard:
- Hint levels I needed most:
- Rubric (1-4): correctness __ idiomatic Go __ tests __ operability __ clarity __
