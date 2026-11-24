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

| 2026-11-24 | W1D2 ex2 | `10~/2` and `10 % 2` with literals; declared `product`, `perRow` but never used them. Output 5 and 0, expected 2 and 2 | Typed numbers by hand instead of the variables just declared (same habit as the unused `final grade` on Day 1) | Operators work on the variables; read the output line back against the task | 1 |
| 2026-11-24 | W1D2 ex1 | Names swapped: `priceAfterDiscount` held 75.0 (the discount), `realDiscount` held 675.0 (the price) | Named the variable before saying what the formula means | Say what `total * discount` means, then name it | 1 |
| 2026-11-24 | W1D2 ex1-3 | Printed bare values instead of `Total: 750`, `After discount: 675.0`; skipped the required comments (ex2 type of `/`, ex3 trace) | Does not re-read the expected output and task text exactly (3rd time, see Day 1) | Treat the output format and comments as part of the task | 2 |

| 2026-11-24 | W1D2 interview Q4 | Said `nickname!` on a null value "returns null as print" | Mixed up `!` (crash) with `?.` (gives null). Same root as the missing-consequence habit: knows the meaning, guesses the outcome | `?.` gives null quietly; `!` throws `Null check operator used on a null value` | 1 |
