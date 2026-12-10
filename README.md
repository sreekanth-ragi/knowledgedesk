# KnowledgeDesk

A multi-tenant "ask your docs" service in Go: tenants add sources (uploads, public git docs repositories, websites); the service ingests, chunks, embeds and indexes them, then answers questions with citations and strict tenant isolation.

This is an 8-week, 40-day learning project run in mentor mode. **Everything in this repository other than the plan documents is written by you.**

- Plan and daily briefs: `docs/plan/week-1.md` to `week-8.md`
- How mentoring works: `docs/MENTOR.md`
- Daily log: `LEARNING.md`
- Progress: `bash scripts/progress.sh`

## Target layout (you create it as the plan asks)

```
cmd/api, cmd/worker, cmd/evalcli
internal/domain, service, store, transport, auth, audit, usage, connector, platform, rag/{ingest,chunk,embed,vector,retrieve,generate,eval}
migrations/, deploy/, docs/adr/, testdata/golden/
```

No private data is needed. Use openly licensed documentation (for example Kubernetes, Prometheus and Go docs; confirm each licence) and your own markdown notes.
