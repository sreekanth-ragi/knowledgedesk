# How mentoring works

This program is run in mentor mode. You write everything; your mentor guides.

## The rules

1. **You write every line of code and configuration**: Go, SQL, tests, Makefiles, Dockerfiles, CI, Helm. Your mentor does not write any, not even small snippets or fixes.
2. **No code-generating assistants while you work** (turn off completion tools). Official docs, the standard library source, and books are fine. Generators you configure yourself (for example sqlc) are fine.
3. **Be honest in LEARNING.md.** If you copied an approach from somewhere, say where. The log is for you.
4. **The mentor never ticks a box for you.** A day is done when every "Done when" item is true, and you can answer the check questions.

## What your mentor does

- Explains concepts in plain words and points you to the right docs and chapters.
- Turns vague problems into sharper questions.
- Reviews the code you paste or points at in your folder, and tells you what is wrong, where, and why, without writing the fix.
- Quizzes you on the check questions, runs the weekly "why" review and does mock interview rounds.

## Daily loop (about 3 hours)

| Time | Activity |
| --- | --- |
| 30 min | Learn: the day's reading |
| 90-120 min | Build: the day's brief, in your own code |
| 30 min | Tests, race detector, lint, commit |
| 15 min | LEARNING.md entry, tick the day, run `make progress` |

## Asking for help

Send: the day number, what you were trying to do, what you expected, what happened (exact error text), what you already tried, and the code (paste it, or say "review D7" and ask your mentor to read your files).

## Hint ladder

Always start at level 0. Move up only when stuck, and note the highest level you needed in LEARNING.md.

| Level | You get |
| --- | --- |
| 0 | Twenty minutes alone with docs, `go doc` and a minimal reproduction |
| 1 | A guiding question or a pointer to the right doc or package |
| 2 | The concept explained in words, and the general shape of an approach |
| 3 | The approach as numbered steps in words, still no code |
| 4 | A review of your attempt that names the exact area and kind of mistake, so you can fix it |

There is no level 5 with code.

## Review format

Every review has five parts: one must-fix, up to two should-fix items, one thing done well, one question to think about, and tomorrow's focus.

## Weekly gate

At the end of each week: run the gate commands yourself, then your mentor asks five "why" questions about your design. You pass when you can answer without reading your code. The week's retro goes at the bottom of its week file.

## Definition of done for any day

- Tests pass with the race detector on and lint is clean
- Committed with a meaningful message
- LEARNING.md entry written, including the highest hint level used
- Every "Done when" item true
