# Error Journal

Every mistake the student makes, with its root cause. Used to find patterns and as data for the future app.

| Date | Lesson | Mistake | Root cause | Fix / what to remember | Repeat count |
|------|--------|---------|------------|------------------------|--------------|
| 2026-11-22 | W1D1 ex2 | Wrote `nickname ?? nickname : null`, a compile error | Mixed up `??` with the ternary `cond ? a : b` | `??` has two sides: `value ?? fallback`, no colon | 1 |
| 2026-11-22 | W1D1 ex2 | Fallback was the null variable, not the text `none`; no `Nickname: ` label | Did not read expected output as the fallback value | Right side of `??` is what you want shown when null | 1 |
| 2026-11-22 | W1D1 ex1 | Declared name, age, height but never printed them | Did the setup half, forgot the print half | Re-read the task output line before submitting | 1 |
| 2026-11-23 | W1D1 ex4 | `s?.toUpperCase` without `()` printed `Closure: ...` | Property vs method: a method call needs `()` | `.length` is a property, `.toUpperCase()` is a method | 1 |
| 2026-11-23 | W1D1 ex1-5 | Unused `final grade` left in after 5 reviews; ex3/ex5 "see the error" steps skipped | Fixes only the compile-blocking items; skips non-blocking feedback | Treat every review point as required; the "read the error" steps are the learning goal | 3 |
| 2026-11-22 | W1D1 ex1-2 | Submitted code that did not compile | Did not run the file before submitting | Always run `dart run` before asking for review | 1 |

- 2026-11-22 | W1 D1 C1 | `bool passExam = true ?? "Passed" : "Failed";` | Cause: thought a bool can hold text and mixed up `??` with `? :` | Fix: bool holds only true/false; use a String for words; ternary taught Day 2.

- 2026-11-22 | W1 D1 C1 (Q&A check) | Said `"77.6"` is a double | Cause: decimal looks like a number, quotes rule not yet automatic | Fix: quotes always mean String.

- 2026-11-22 | W1 D1 (Q&A) | Said "values from APIs are implicit" | Cause: mixed up declaration style (explicit/implicit) with the source of the value | Fix: explicit/implicit = how the variable is written, not where data comes from.
