# Week 5: RAG: ingestion, chunking and embeddings

Turn documents into chunks and vectors, idempotently.

How to use this file: tick a day only when every "Done when" item is true. You write all the code and config. Ask your mentor for hints using the ladder in `docs/MENTOR.md`.

- [ ] **D21: Parsing documents**
  - **Objective:** Extract clean, structured text from messy inputs.
  - **Learn (30 min):** Markdown structure, HTML text extraction, a PDF text library (compare two, then choose).
  - **Build (about 2 h):** Write parsers that turn markdown, HTML and PDF into plain text with structure preserved (headings at least). Store raw and parsed forms with versions. Never panic on bad input.
  - **Done when:**
    - Parsers work on real documents from your corpora
    - Fuzz test shows no panics
    - Parsed output keeps heading hierarchy
  - **Check yourself (answer in LEARNING.md):**
    - What information is lost when you flatten HTML to text?
    - Why keep the raw document?
    - How do you handle encodings?

- [ ] **D22: Fixed and recursive chunking**
  - **Objective:** Understand chunking as the main quality lever in RAG.
  - **Learn (30 min):** Why chunk size matters, token counts vs characters, overlap, recursive splitting by separators.
  - **Build (about 2 h):** Design a chunker abstraction yourself. Implement fixed-size with overlap and a recursive strategy. Decide how you measure size and justify it.
  - **Done when:**
    - Property test: no chunk exceeds the limit
    - Property test: stitching chunks back together recovers the original text
    - Output is deterministic
  - **Check yourself (answer in LEARNING.md):**
    - What goes wrong with chunks that are too small or too big?
    - What does overlap buy and cost?
    - How would you test a chunker with property-based testing?

- [ ] **D23: Heading-aware chunking and metadata**
  - **Objective:** Use document structure and carry metadata for filtering and citations.
  - **Learn (30 min):** Section paths, not splitting code blocks or tables, metadata design for ACLs.
  - **Build (about 2 h):** Implement a markdown-aware chunker that keeps section paths and never splits inside a code block. Attach metadata: source, section path, tenant, collection, ACL. Compare it with the earlier strategies on the same documents and write down what you see.
  - **Done when:**
    - Code blocks stay whole
    - Every chunk carries the metadata needed for citations and access control
    - Your comparison notes are in LEARNING.md
  - **Check yourself (answer in LEARNING.md):**
    - Why do citations need section paths?
    - How will tenant and ACL metadata be used at query time?
    - Which strategy do you expect to win and what will test that?

- [ ] **D24: Embeddings**
  - **Objective:** Understand what an embedding is and build a safe, cheap embedder.
  - **Learn (30 min):** What embeddings represent, cosine similarity and normalization, batching, API rate limits.
  - **Build (about 2 h):** Design an embedder abstraction. Implement one hosted-API provider and one local provider (Ollama). Add batching, retries and a content-hash cache table. Record model name and dimensions with every vector. Keep keys out of the code and the repo.
  - **Done when:**
    - Tests with a fake server cover retries and rate-limit responses
    - Cache hit means no provider call (test it)
    - Model and dimension are stored with vectors
  - **Check yourself (answer in LEARNING.md):**
    - Why does the model name need to be stored with each vector?
    - What happens to stored vectors when you switch models?
    - How do you keep batching from breaking per-document error handling?

- [ ] **D25: Idempotent ingestion pipeline**
  - **Objective:** Chain connector, parser, chunker, embedder and store reliably.
  - **Learn (30 min):** Pipelines through the outbox, status state machines, dead-letter handling.
  - **Build (about 2 h):** Wire the stages through your outbox and worker. Give documents a status lifecycle. Make the pipeline safe to re-run and define what happens on partial failure.
  - **Done when:**
    - Re-running on unchanged documents embeds nothing (prove it with counters)
    - A failure mid-document leaves a recoverable state
    - Poison documents end in a dead-letter state with a reason
  - **Check yourself (answer in LEARNING.md):**
    - How do you make each stage idempotent?
    - What is your policy for repeated failures?
    - How would you re-embed everything after a model change without downtime?

- [ ] **Gate:** Re-running ingestion on unchanged documents embeds nothing twice.

## Retro

- What worked:
- What was hard:
- Hint levels I needed most:
- Rubric (1-4): correctness __ idiomatic Go __ tests __ operability __ clarity __
