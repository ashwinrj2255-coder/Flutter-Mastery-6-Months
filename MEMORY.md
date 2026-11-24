# Progress Memory

Read this at the start of every session. Update at the end. Keep in sync with the checklist in `CLAUDE.md`. Details live in `progress/` and `lessons/`.

## Current position
- Start date: 2026-11-22
- Month / Week: Month 1, Week 1, Day 1 (Dart basics): Chunk 1 (variables and types) taught, student said "understood" (2026-11-22; did not answer the check question). Chunk 2 (`final` vs `const`) taught, student answered check correctly. Chunk 3 (nullable types `?`) taught, student answered check correctly; student has no doubts. Chunk 4 (`??`, `?.`, `!`, `late`) taught, student answered check correctly (Unknown / null). All 4 Day 1 chunks done, student said "understood". Exercises given (5, in exercises/w01-d01.dart). Ex 1 and 2 done 2026-11-23 after 6 review rounds (output matches; ex2 label sits in the fallback string, not outside `??`; unused `final grade` left). Ex 3, 4, 5 done 2026-11-23 (file runs clean; student read all three real errors incl. `LateInitializationError`). Day 1 exercises COMPLETE. Interview questions D1-Q1..Q4 asked 2026-11-23: Q1 correct, Q2 partial, Q3 partial, Q4 correct (see interview-bank.md). Day 1 DONE. Next session: warm-up quiz on Q2 and Q3 (quiz-master), then Day 2 (operators and control flow). Then code-reviewer, then 4 interview questions (D1-Q1..Q4). Day 1 has 4 chunks: 3 = `?`, 4 = `??`, `?.`, `!`, `late`. Nothing is marked taught. Only `/taught` or the student's words mark it.
- Overall completion: under 1% (Day 1 of about 168 done)
- Last session date: 2026-11-24
- 2026-11-23 session: Day 2 started. Week 1 split per `syllabus.md`: D2 = operators (incl. ternary). Chunk 0 (warm-up fix of D1-Q2/Q3: `var` vs `dynamic`, `??` vs `!`) presented; student answered check correctly (chose `??`, good reason) but left out the `!` crash. Day 2 Chunk 1 (arithmetic `+ - * / ~/ %`) presented; check answered correctly (`int total = 10 / 2;` fails, `/` gives double); slips: said 2.0 not 5.0, said error is "returned" (it is compile time). Day 2 Chunk 2 (assignment shortcuts `+= -= *= ++ --`) presented; check answered correctly (28), first try. Day 2 Chunk 3 (comparison, logical `&& || !`, `!` NOT vs `!` null assertion) presented; check answered correctly (false, true), first try. Day 2 Chunk 4 (ternary `? :` vs `??`) presented; student gave the right output (pass, written lowercase; real output is `Pass`) but did not write the fixed line (`score >= 40 ? "Pass" : "Fail"`). Day 2 Chunk 5 (`is`, `is!`, `as`) presented; checks answered (false, crash) correct but gave no reason for the crash. All 5 Day 2 chunks presented; student said "yes understood" 2026-11-24. Lesson file lessons/w01-d02-operators.md written. 6 exercises submitted 2026-11-24 and reviewed (code-reviewer): ex 3,4,5,6 pass; ex1 needs print format and swapped names fixed; ex2 fails (hardcoded literals, wrong output). Re-review 2026-11-24: ex1, ex2 fixed (names, format, variables used, type comment). Ex3 trace comment still missing; stray `print(total)` on line 6. After the comment is added: D2-Q1..Q4. Next: Day 2 exercises only after student says understood.
- 2026-11-24 (2nd session): warm-up done (Q1 half: forgot `!` crashes; Q2 ok; Q3 half: said `is` true + 'as = inference'; Q4 ok, no outputs given). Day 3 Chunk 1 (if/else if/else) presented, check answered correctly with reason. Chunk 2 (switch, no fall-through, default) presented, check answered correctly. Chunk 3 (for, while) presented, check answered correctly. Chunk 4 (for-in, break, continue) presented, check pending (expect 1 2 4).
- (old) RESUME HERE: Day 2 DONE 2026-11-24 (student said understood after the `!` crash re-explanation). Next session: warm-up on `!` crash (D1-Q3, D2-Q4), `is` vs `as` (D2-Q3), `/` vs `~/` (D2-Q1), `var` vs `dynamic` (D1-Q2), then Day 3 control flow (syllabus.md). Teacher decides; do not ask the student.
- (old) Day 1 is finished. Student stopped for the day. Next session: Day 2 (operators and control flow), starting with a short warm-up quiz on D1-Q2 and D1-Q3.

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
1. Day 2 (operators and control flow): short warm-up on D1-Q2 (`var` vs `dynamic`) and D1-Q3 (`??`, `!`) first, then teach live in small chunks.
2. Exercises and interview questions only after the student says they understood.

## Session log
| Date | Topics covered | Result / notes |
|------|----------------|----------------|
| 2026-11-22 | Plan created, level assessed, Day 1 lesson written, NOT taught yet, tracking system built | Exercises pending |
