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
| D2-Q4 | w01-d02 | What does `!` mean in Dart? (two meanings) | partial | 2026-11-24 | NOT right; null `!` described as "never null" with no crash consequence (4th time); `!.` is not an operator, it is `!` then `.`. Same day re-answer: "trust me it's not null" right but still no crash consequence and still wrote `!.`. Recheck in 1 day. 2026-11-25 warm-up (`n!` on null): 'runtime ig': when right, the what (crash, `Null check operator used on a null value`) missing |
| D3-Q1 | w01-d03 | Difference between `while` and `do-while`? Real case for `do-while`? | partial | 2026-11-25 | Difference right (checks first vs runs then checks, at least 1 run). Real case: "idk", even right after writing the retry-login do-while (ex6b): did not link exercise to concept. Model: retry login/network call, must try once before knowing it failed. Recheck in 1 day. 2026-11-25 warm-up: 'action must be done before checking, login button press': CORRECT (still 'ig'). Recheck in 3 days |
| D3-Q2 | w01-d03 | Difference between `break` and `continue`? What happens to the lines below them? | partial | 2026-11-25 | `break` right. `continue` described as "skips the part of the loop mentioned in the condition" (vague: it skips the REST OF THIS ROUND, goes to next round). Said "continue can allow further down": unclear whether lines below run (they do not) or next rounds run (they do). Chunk 4 had the same 'lines below still run' model. Recheck in 1 day. 2026-11-25 warm-up: WRONG, 'lines below may or may not run, depends on a condition after continue' (3rd time). Re-taught with a run trace; recheck after fix |
| D3-Q3 | w01-d03 | Switch statement vs switch expression in Dart 3? What does "exhaustive" mean? | partial | 2026-11-25 | Core right in 5 words ("does something / gives value, all case covered"). Too thin for an interview: no consequence (missing case = compile error), no `_`, no example. Recheck in 1 day: ask for full answer shape. 2026-11-25 warm-up (int switch without `_`): 'compile time ig': when right, the what (compile error, program does not run) missing |
| D3-Q4 | w01-d03 | When do you use `for`, `for-in` and `while`? | partial | 2026-11-25 | Rules right (fixed count / lists / until condition). Skipped the asked real app case for each (two-part answer, one part given again). Model: `for` = 5 rows of stars or times table; `for-in` = sum cart prices; `while` = OTP countdown or retry until success. Recheck in 1 day |

| D4-Q1 | w01-d04 | Positional vs named parameters? What does `required` do? | partial | 2026-12-01 | Positional right (order matters). Named wrong at first (examples had no `name:` and no `{ }`). `required` idea right, syntax wrong. Rewrite attempt: nested `{ [ ] }`, then fixed after review. Recheck in 1 day. |
| D4-Q2 | w01-d04 | Why does `int x = voidFunc();` fail? | correct | 2026-12-01 | `void` returns nothing; compile error. Both parts given. |
| D4-Q3 | w01-d04 | What is `=>`? When can't you use it? | partial | 2026-12-01 | Example right. Missed: one expression only; no multi-statement body. Recheck. |
| D4-Q4 | w01-d04 | What is a callback? Flutter example? | partial | 2026-12-01 | Said "one function inside another". Missing: passed as a value, called later by the receiver. No Flutter example (`onPressed`). Check on who decides what/how many: mostly right. Recheck. |

## Spaced repetition rule
Re-ask `wrong` and `partial` questions after 1 day, 3 days, 7 days, 21 days. Mix old questions into every new lesson's quiz.
