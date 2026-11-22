# Progress Memory

Read this at the start of every session. Update at the end. Keep in sync with the checklist in `CLAUDE.md`. Details live in `progress/` and `lessons/`.

## Current position
- Start date: 2026-11-22
- Month / Week: Month 1, Week 1, Day 1 (Dart basics): Chunk 1 (variables and types) taught, student said "understood" (2026-11-22; did not answer the check question). Chunk 2 (`final` vs `const`) taught, student answered check correctly. Chunk 3 (nullable types `?`) taught, student answered check correctly; student has no doubts. Chunk 4 (`??`, `?.`, `!`, `late`) taught, student answered check correctly (Unknown / null). All 4 Day 1 chunks done, student said "understood". Exercises given (5, in exercises/w01-d01.dart). Ex 1 and 2 done 2026-11-23 after 6 review rounds (output matches; ex2 label sits in the fallback string, not outside `??`; unused `final grade` left). Ex 3, 4, 5 done 2026-11-23 (file runs clean; student read all three real errors incl. `LateInitializationError`). Day 1 exercises COMPLETE. Interview questions D1-Q1..Q4 asked 2026-11-23: Q1 correct, Q2 partial, Q3 partial, Q4 correct (see interview-bank.md). Day 1 DONE. Next session: warm-up quiz on Q2 and Q3 (quiz-master), then Day 2 (operators and control flow). Then code-reviewer, then 4 interview questions (D1-Q1..Q4). Day 1 has 4 chunks: 3 = `?`, 4 = `??`, `?.`, `!`, `late`. Nothing is marked taught. Only `/taught` or the student's words mark it.
- Overall completion: under 1% (Day 1 of about 168 done)
- Last session date: 2026-11-23
- RESUME HERE: Day 1 is finished. Student stopped for the day. Next session: Day 2 (operators and control flow), starting with a short warm-up quiz on D1-Q2 and D1-Q3.

## Student profile (summary)
- Beginner in Dart, Flutter, Python. Flutter installed. 4 hours per day.
- Wants: teacher-style learning, all lessons/exercises/questions saved to files, behaviour and learning patterns tracked, future Flutter learning app built from this history.
- Full profile: `progress/learner-profile.md`

## Setup decisions (2026-11-22)
- Project folder in iCloud: `Flutter-Mastery-6-Months/`. Student creates Dart code with `dart create` inside it.
- Prompt hook logs every prompt to `progress/prompt-log.md`.
- Subagents: `code-reviewer`, `quiz-master`, `profile-analyst`.
- Side questions: second "Q&A" session in the same folder (student dislikes `/btw`: never suggest it).

## Session roles
- Teaching session: teach concepts live in small chunks FIRST, student asks questions only in the Q&A session, exercises only after student says ready.
- Q&A session (second terminal, same folder): the student types `/qa` first. Command file: `.claude/commands/qa.md`. It answers doubts about the current place only, as a senior mentor, then appends to `qa-notes.md`. Teaching session must read `qa-notes.md` at start to see new confusions.
- Keep "Current position" above accurate to the chunk (update after every chunk): `/qa` reads it to know where the student is.
- End every teaching chunk with one line: "Any doubt? Open a new terminal and type /qa."

## Next task
1. Teach Day 1 live in chat, starting from Chunk 1 (variables and types), as if never taught. Then `final` vs `const`, then null safety (`?`, `??`, `?.`, `!`, `late`). Ask the student after each chunk; mark taught only via `/taught`.
2. Only after the student says they understood: exercises in `lessons/w01-d01-variables-types-null-safety.md`, interview questions, review with `code-reviewer`.
3. Then Day 2: operators and control flow.

## Session log
| Date | Topics covered | Result / notes |
|------|----------------|----------------|
| 2026-11-22 | Plan created, level assessed, Day 1 lesson written, NOT taught yet, tracking system built | Exercises pending |
