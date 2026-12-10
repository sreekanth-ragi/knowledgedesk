# Week 6: RAG: vector storage and retrieval

Store vectors, search them with tenant filters, add keyword search and fuse the results.

How to use this file: tick a day only when every "Done when" item is true. You write all the code and config. Ask your mentor for hints using the ladder in `docs/MENTOR.md`.

- [ ] **D26: pgvector storage**
  - **Objective:** Store and query vectors in Postgres.
  - **Learn (30 min):** The pgvector extension, vector column dimensions, HNSW vs IVFFlat indexes and their parameters, distance operators.
  - **Build (about 2 h):** Write the migration for vector storage. Design a vector store abstraction yourself, implement it on pgvector, and test upsert, search and delete.
  - **Done when:**
    - Upsert, search and delete work and are tested
    - You can explain your chosen index type and parameters
    - Dimension mismatches are rejected with a clear error
  - **Check yourself (answer in LEARNING.md):**
    - HNSW vs IVFFlat: what does each trade?
    - What does the distance operator you chose mean?
    - What breaks if a vector has the wrong dimension?

- [ ] **D27: Filtered similarity search**
  - **Objective:** Apply tenant and metadata filters correctly inside the query.
  - **Learn (30 min):** Pre-filtering vs post-filtering in approximate search, recall under selective filters, reading query plans.
  - **Build (about 2 h):** Implement search with mandatory tenant filtering and optional metadata filters inside the query. Test with several tenants of different sizes. Inspect plans. Document any recall problem you observe with selective filters.
  - **Done when:**
    - Tenant filter cannot be omitted (enforced by the API shape)
    - Tests with multiple tenants never leak results
    - Notes on recall behaviour under tight filters
  - **Check yourself (answer in LEARNING.md):**
    - Why must tenant filtering happen in the query rather than after?
    - What can go wrong with approximate indexes and filters?
    - How would you detect that?

- [ ] **D28: Keyword search with full-text**
  - **Objective:** Cover what embeddings are bad at: exact terms and identifiers.
  - **Learn (30 min):** tsvector, tsquery, GIN indexes, ranking functions, language configurations.
  - **Build (about 2 h):** Add full-text search over chunks with a GIN index and ranked results, scoped by tenant. Write tests with queries embeddings struggle with, such as exact flag names or error strings.
  - **Done when:**
    - Ranked keyword results work and are tenant-scoped
    - Tests include exact-term queries
    - Index is used (show the plan)
  - **Check yourself (answer in LEARNING.md):**
    - Why do you need keyword search if you have vectors?
    - How are ts_rank scores different from vector distances?
    - What queries will each approach fail on?

- [ ] **D29: Hybrid retrieval with Reciprocal Rank Fusion**
  - **Objective:** Combine rankings without comparing incomparable scores.
  - **Learn (30 min):** Reciprocal Rank Fusion, concurrent fan-out, deadlines, degraded modes.
  - **Build (about 2 h):** Implement RRF yourself. Run keyword and vector searches concurrently with errgroup and a deadline. Decide what happens when one leg fails or times out and implement it.
  - **Done when:**
    - Unit tests for fusion with hand-computed expected results
    - A failing leg yields results from the other leg plus a signal that the answer is degraded
    - Race detector clean
  - **Check yourself (answer in LEARNING.md):**
    - Why fuse by rank instead of by score?
    - What does the constant in RRF control?
    - Why is a degraded mode better than failing?

- [ ] **D30: Second vector store and contract tests**
  - **Objective:** Prove your abstraction is real by implementing it twice.
  - **Learn (30 min):** Qdrant basics and its filtering model, contract testing.
  - **Build (about 2 h):** Implement the vector store abstraction on Qdrant. Write one shared test suite that runs against both stores. Record every behavioural difference you hit. Hand-write 15 questions with expected source documents and measure recall@5.
  - **Done when:**
    - Same suite passes on both stores
    - Differences are documented
    - First recall@5 number recorded with the 15 questions
  - **Check yourself (answer in LEARNING.md):**
    - Where did your abstraction leak?
    - What differed in filtering semantics?
    - What is recall@5 and what is it blind to?

- [ ] **Gate:** Recall@5 of at least 0.7 on a first golden set built from the public documentation.

## Retro

- What worked:
- What was hard:
- Hint levels I needed most:
- Rubric (1-4): correctness __ idiomatic Go __ tests __ operability __ clarity __
