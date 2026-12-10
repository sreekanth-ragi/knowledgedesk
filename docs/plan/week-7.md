# Week 7: RAG: generation, conversations and evaluation

Produce cited answers, stream them, keep conversations, and measure quality.

How to use this file: tick a day only when every "Done when" item is true. You write all the code and config. Ask your mentor for hints using the ladder in `docs/MENTOR.md`.

- [ ] **D31: LLM client and prompt building**
  - **Objective:** Call a model safely and fit context into a budget.
  - **Learn (30 min):** Your chosen provider's API docs (the Anthropic API is one option), token budgeting, prompt structure and delimiters for untrusted context.
  - **Build (about 2 h):** Design an LLM client abstraction yourself. Build a prompt builder that fits retrieved chunks and instructions within a token budget, marks retrieved text clearly as untrusted data, and asks for citations. Test it with a fake client.
  - **Done when:**
    - Budget enforcement tested (what is dropped first and why)
    - No real API calls in unit tests
    - Keys come from config only
  - **Check yourself (answer in LEARNING.md):**
    - How do you decide which chunks to drop when over budget?
    - Why mark retrieved text as untrusted?
    - How do you count tokens when the provider's tokenizer differs from yours?

- [ ] **D32: Citations and refusing to guess**
  - **Objective:** Make answers checkable and honest.
  - **Learn (30 min):** Grounded generation, citation formats, thresholds for weak retrieval.
  - **Build (about 2 h):** Define the answer structure so each claim references chunk ids. Verify citations only point at chunks that were actually retrieved. Decide a rule for answering that the documents do not contain the answer, and implement it.
  - **Done when:**
    - A fake model that cites a non-retrieved chunk is caught
    - Weak retrieval yields an honest 'not found in your documents' answer
    - Tests cover both
  - **Check yourself (answer in LEARNING.md):**
    - How do you detect an invented citation?
    - How did you choose the weak-retrieval rule and how would you tune it?
    - What are the failure modes of thresholds on scores?

- [ ] **D33: Streaming and conversations**
  - **Objective:** Stream tokens to clients and manage history.
  - **Learn (30 min):** Server-sent events, `http.Flusher`, detecting client disconnects, conversation memory strategies.
  - **Build (about 2 h):** Implement a streaming endpoint with server-sent events. When the client disconnects, the model call must stop. Store conversations per user and include prior turns within a token budget.
  - **Done when:**
    - Test proves disconnect cancels the upstream call
    - Conversations are tenant- and user-scoped
    - History is truncated by budget, not by count
  - **Check yourself (answer in LEARNING.md):**
    - How does Go tell you the client went away?
    - What is backpressure and where can it occur here?
    - How do you summarise or trim history without losing key facts?

- [ ] **D34: Golden set and evaluation CLI**
  - **Objective:** Replace opinions with numbers.
  - **Learn (30 min):** Retrieval metrics: recall@k, MRR, nDCG at a conceptual level; building evaluation sets.
  - **Build (about 2 h):** Write 30 to 50 questions with expected source documents across your corpora. Build a command-line tool that runs retrieval for each question and prints recall@k and MRR, exiting non-zero when below a threshold you set.
  - **Done when:**
    - Results are reproducible between runs
    - Tool output is readable and machine-checkable
    - Questions cover easy, hard and unanswerable cases
  - **Check yourself (answer in LEARNING.md):**
    - What biases can creep into a golden set you wrote yourself?
    - What does MRR reward that recall@k does not?
    - How big must a set be to trust a 2% change?

- [ ] **D35: Feedback and the experiment**
  - **Objective:** Run a real experiment and decide with data.
  - **Learn (30 min):** Experiment design, ablations, writing ADRs with evidence.
  - **Build (about 2 h):** Store thumbs up and down feedback per answer. Run a comparison across chunking strategies, chunk sizes and vector-only vs hybrid on your golden set. Write an ADR with the numbers and your decision.
  - **Done when:**
    - Feedback is stored and tenant-scoped
    - Comparison table with real numbers exists
    - ADR states the decision and what would change it
  - **Check yourself (answer in LEARNING.md):**
    - Which change moved the metrics most?
    - What would you test next?
    - Where might your evaluation mislead you?

- [ ] **Gate:** Hybrid retrieval beats vector-only on your golden set, with the numbers recorded in an ADR.

## Retro

- What worked:
- What was hard:
- Hint levels I needed most:
- Rubric (1-4): correctness __ idiomatic Go __ tests __ operability __ clarity __
