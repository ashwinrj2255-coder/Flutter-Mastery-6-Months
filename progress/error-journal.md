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
| 2026-11-25 | W1D3 C4 check | `continue` at 3, `break` at 5 over [1..5]: answered `1, 2, 4, 5` (expected `1 2 4`). With `continue` changed to `break`: answered `1,2,3,4` (expected `1 2`) | Thinks the current round still finishes (the `print` below runs) after `break`. Does not see that `break`/`continue` jump at once and skip the lines below them | Trace round by round: once `break`/`continue` runs, nothing below it runs in that round | 1 |
| 2026-11-25 | W1D3 C6 check | Said a switch without default never compiles | Mixed the default/`_` with the real rule (switch expression must be exhaustive). Statements can skip default | Rule is 'cover every possible value'; `_` is only one way to do that | 1 |
| 2026-11-25 | W1D3 ex5 | Broke on `"John"` instead of finding `Meena`; printed `Checked: Meena`, not `Found Meena`. "John never appears" true only by coincidence (last item) | Read the output rule ("John must never appear") as the goal, not the search ("look for Meena, stop when found") | Ask "what am I searching for, what prints when found, when do I stop?" before coding | 1 |
| 2026-11-25 | W1D3 ex4b | `i++` on the `for-in` loop variable | Mixed the classic `for` pattern into `for-in`; `for-in` moves to the next item itself | In `for-in` the loop gives you the next item; never step the variable | 1 |
| 2026-11-25 | W1D3 ex1, ex3 | Leading space in ` Delivery fee`, missing `Status: ` prefix, `result` instead of asked `label`, new `statuses = 'cancelled'` instead of the same status | Pre-submit checklist item 2 (compare output letter by letter) skipped; output comments written from memory, not copied from the run | Copy the run output into comments; compare with task text before submitting | 3 |
| 2026-11-25 | W1D3 ex6b | Wrote a separate `while (loggedIn == false)` loop that never changes `attempts` (endless loop), then a `do { }` with no `while (...);` (compile error "Expected 'while' before this."). Login check on 3 not 2; success text hardcoded | Split one job into two loops: did not see that the body of ONE do-while does all steps (count, print, check). Forgot the `while (...);` tail taught as the syntax trap | One loop: body = add, print, check; condition after the body; result printed after the loop with if/else | 1 |
| 2026-11-25 | W1D3 interview Q2 | "continue can allow further down"; continue "skips the part mentioned in the condition" | Same model as the Chunk 4 check: unsure that lines below a jump statement never run in that round; mixes 'this round' with 'next rounds' | continue = rest of THIS round skipped, NEXT round starts; break = whole loop ends | 4 (2026-11-25 warm-up: 'lines below may or may not run, if a condition is after continue'; re-check: `B 1 A B2B3`) |
