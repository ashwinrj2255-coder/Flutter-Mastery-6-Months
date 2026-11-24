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
| QA-6 | w01-d02 | What does `~/` return for `10 ~/ 4` and `11 ~/ 4`? Does it round? | new | 2026-11-23 | from /qa doubt: student thought `~/` rounds; it truncates |
| QA-7 | w01-d02 | What are `is`, `is!` and `as` called, and what does each one do? | new | 2026-11-24 | from /qa doubt: keyword vs operator naming |
| QA-8 | w01-d02 | When would you use `as` in real code, what happens if the cast is wrong, and how do you make it safe? | new | 2026-11-24 | from /qa doubt: could not see why `as` is needed when the value is visible |
| D2-Q1 | w01-d02 | Difference between `/` and `~/`? What does `10 ~/ 4` give? | partial | 2026-11-24 | `~/` and answer 2 right; missed that `/` always gives a double (`2.5`) and that `~/` truncates, never rounds. Same day re-answer: correct (double vs int). Recheck in 1 day |
| D2-Q2 | w01-d02 | Difference between ternary `? :` and `??`? | correct | 2026-11-24 | Idea right; said "default" for the two values: say "value if true / value if false"; add `??` checks only null, no colon |
| D2-Q3 | w01-d02 | Difference between `is` and `as`; what happens if `as` is wrong? | partial | 2026-11-24 | Said `as` "checks the type" (that is `is`); `as` is a cast/promise; wrong `as` throws `TypeError` at run time (answer was "crash or error ig": unsure). Same day re-answer: "cast, wrong type = error" correct. Recheck in 1 day |
| D2-Q4 | w01-d02 | What does `!` mean in Dart? (two meanings) | partial | 2026-11-24 | NOT right; null `!` described as "never null" with no crash consequence (4th time); `!.` is not an operator, it is `!` then `.`. Same day re-answer: "trust me it's not null" right but still no crash consequence and still wrote `!.`. Recheck in 1 day |

## Spaced repetition rule
Re-ask `wrong` and `partial` questions after 1 day, 3 days, 7 days, 21 days. Mix old questions into every new lesson's quiz.
