# Interview Question Bank

Every interview question asked during lessons goes here, so you can revise or re-quiz later.
Status values: `new`, `correct`, `partial`, `wrong`, `mastered` (3 correct answers in a row, spaced out).

| ID | Lesson | Question | Status | Last asked | Notes (what the student missed) |
|----|--------|----------|--------|------------|---------------------------------|
| D1-Q1 | w01-d01 | Difference between `final` and `const`? | correct | 2026-11-23 | Say "compile time", add examples and the Flutter `const` widget reason |
| D1-Q2 | w01-d01 | Difference between `var` and `dynamic`? | partial | 2026-11-23 | Said `var` "initializes explicit values" (it infers type); missed that `dynamic` skips compile-time checks so errors appear at run time |
| D1-Q3 | w01-d01 | What do `?`, `??`, `?.`, `!` do? | partial | 2026-11-23 | `??` called "another null value" (it is a non-null fallback); `!` explained backwards, missed that it throws if null |
| D1-Q4 | w01-d01 | When would you use `late`? | correct | 2026-11-23 | Add: type stays non-nullable; reading before set throws `LateInitializationError` |
| QA-1 | w01-d01 | Is Dart statically or dynamically typed? What is type inference and what does `var` do? | new | 2026-11-22 | from /qa doubt |
| QA-2 | w01-d01 | What is the difference between JIT and AOT compilation in Dart, and which does hot reload use? | partial | 2026-11-22 | from /qa doubt; model answer in qa-notes.md |
| QA-3 | w01-d01 | `final x = DateTime.now();` works but `const x = DateTime.now();` fails. Why? | new | 2026-11-22 | from /qa doubt |
| QA-4 | w01-d01 | When do you use `var`, `final` and `const` in real code? What is the best-practice default? | new | 2026-11-22 | from /qa doubt |
| QA-5 | w01-d01 | What does `!` do, when is it dangerous, and give a real case where a value is nullable even though you know it exists? | new | 2026-11-22 | from /qa doubt |

## Spaced repetition rule
Re-ask `wrong` and `partial` questions after 1 day, 3 days, 7 days, 21 days. Mix old questions into every new lesson's quiz.
