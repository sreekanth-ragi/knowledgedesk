# Week 1: Foundations and domain

Go tooling, a clean project layout, a domain model, and an HTTP skeleton with graceful shutdown and middleware.

How to use this file: tick a day only when every "Done when" item is true. You write all the code and config. Ask your mentor for hints using the ladder in `docs/MENTOR.md`.

- [ ] **D1: Bootstrap the module, tooling and a first test**
  - **Objective:** Be able to create, build, test and lint a Go module from nothing.
  - **Learn (30 min):** A Tour of Go (packages, interfaces, errors). Effective Go, the Errors section. Go blog: Working with Errors in Go 1.13.
  - **Build (about 2 h):** Create an empty module named knowledgedesk. Create the directory layout from the README. Write a Makefile with targets for build, test (race detector on), vet, fmt and lint. Install golangci-lint and write a minimal config. Write one tiny package with a single function and a table-driven test for it. Add a .gitignore, run git init and make a first commit.
  - **Done when:**
    - `make test` passes with the race detector on
    - `make lint` reports nothing
    - The layout matches the README
    - First commit exists with a meaningful message
  - **Check yourself (answer in LEARNING.md):**
    - What does the race detector actually detect, and what can it not detect?
    - Why are table-driven tests the Go convention?
    - What is the difference between `errors.Is` and `errors.As`, and when do you need each?

- [ ] **D2: Model Tenant, User, Collection and Document**
  - **Objective:** Design domain types that enforce their own rules and know nothing about HTTP or databases.
  - **Learn (30 min):** Go structs and methods, value vs pointer receivers, constructors, unexported fields, "make the zero value useful". Decide how you will generate IDs (the standard library has no UUID type; read about your options).
  - **Build (about 2 h):** In the domain package, design the four entities and decide their fields yourself: identity, timestamps, tenant ownership, and for documents a content hash and a status. Write constructors that validate input and return typed errors. Define errors for not-found, invalid input and conflict. Write down your ID decision and why in LEARNING.md. The package may not import net/http or any database package.
  - **Done when:**
    - Table tests cover valid and invalid input for each entity
    - `go list -deps` for the package shows no HTTP or database imports
    - Coverage on the package is at least 90%
    - Error types can be inspected with `errors.Is` or `errors.As`
  - **Check yourself (answer in LEARNING.md):**
    - Why must the domain package not import transport code?
    - When did you choose a pointer receiver and why?
    - What ID strategy did you pick and what are its trade-offs?

- [ ] **D3: Config, structured logging and graceful shutdown**
  - **Objective:** Load configuration safely and shut a server down without dropping in-flight work.
  - **Learn (30 min):** `os/signal`, `context`, `http.Server.Shutdown`, the `log/slog` package and its handlers, twelve-factor config.
  - **Build (about 2 h):** Write a config package that reads environment variables with defaults and validation (listen address, log level, shutdown timeout, database URL). Write the API entry point: build a logger from config, start an http.Server with sensible timeouts, expose a health endpoint, and on SIGINT or SIGTERM shut down within the configured timeout.
  - **Done when:**
    - `curl` on the health endpoint returns success
    - Ctrl+C logs a shutdown message and exits with status 0
    - A deliberately slow request that is in flight finishes during shutdown
    - Invalid config exits non-zero with a clear message
    - Config has tests, including invalid values
  - **Check yourself (answer in LEARNING.md):**
    - What happens if you call Shutdown and do not wait for it to return?
    - Why set a header-read timeout on the server?
    - Why does ListenAndServe return an error after a clean Shutdown, and how do you tell it apart from a real failure?

- [ ] **D4: Routing, handlers and a consistent error envelope**
  - **Objective:** Build HTTP handlers whose errors all look the same and map cleanly from domain errors.
  - **Learn (30 min):** The chi router docs, `http.Handler` vs `http.HandlerFunc`, JSON encoding and decoding, HTTP status code semantics.
  - **Build (about 2 h):** Add chi as your first dependency. Define a small service-layer interface for collections and write a temporary in-memory implementation yourself. Build handlers to create and fetch a collection. Validate input and return 400 with useful messages. Use one JSON error shape everywhere. Translate domain errors to status codes in exactly one place. Limit request body size.
  - **Done when:**
    - Handler tests using httptest cover success, validation failure, not found, malformed JSON and oversized body
    - Every error response has the same JSON shape
    - Status mapping lives in one function
  - **Check yourself (answer in LEARNING.md):**
    - Where should error-to-status mapping live and why?
    - Why define the interface in the package that uses it?
    - What goes wrong if a handler writes the status and then fails to encode the body?

- [ ] **D5: Middleware stack**
  - **Objective:** Understand middleware as function composition and what order means.
  - **Learn (30 min):** The middleware pattern, typed context keys, the difference between `http.TimeoutHandler` and context deadlines.
  - **Build (about 2 h):** Write your own middleware for request ID, access logging, panic recovery and per-request timeout (do not use chi's built-ins for these; the point is to learn). Choose and justify the order. The request ID must appear in log lines and in the error envelope.
  - **Done when:**
    - Test: ID generated when absent and echoed when present
    - Test: a panicking handler returns the error envelope and the server stays up
    - Test: a slow handler sees its context cancelled at the timeout
    - Log lines contain the request ID
  - **Check yourself (answer in LEARNING.md):**
    - Why use a private custom type for context keys?
    - Why does recovery need to sit near the outside of the chain?
    - What should and should not be stored in a request context?

- [ ] **Gate:** `make test lint` is green, the server shuts down cleanly, and you can explain every middleware and the order you chose.

## Retro

- What worked:
- What was hard:
- Hint levels I needed most:
- Rubric (1-4): correctness __ idiomatic Go __ tests __ operability __ clarity __
