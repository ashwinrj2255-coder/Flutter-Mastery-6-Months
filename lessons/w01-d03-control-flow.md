# Week 1, Day 3: Control flow

Status: all 6 chunks taught live in chat on 2026-11-24/25. Student said "understood" on 2026-11-25. Exercises given 2026-11-25.

## Chunk 1: `if` / `else if` / `else`
Real app: order status, age check, showing a different message for each case.
- `if (condition) { ... }`: the condition must be a `bool`.
- Dart checks from the top and runs only the first branch that is true. The rest are skipped.
- `else` runs when no branch above it was true.
- Category: statement (it does something, it does not give a value). For "pick a value", use the ternary from Day 2.

## Chunk 2: switch statement
Real app: order status screen (`'placed'`, `'shipped'`, `'delivered'`).
- `switch (value) { case 'a': ... default: ... }`
- Dart 3: no fall-through. A case with code ends on its own; no `break` needed.
- `default` runs when no case matches. A switch statement is allowed to have no `default`; then nothing happens when nothing matches.
- Check (2026-11-24): status `'cancelled'` with no matching case printed `Unknown status` from `default`.

## Chunk 3: `for` and `while`
Real app: print 5 rows, count down an OTP timer.
- `for (var i = 0; i < 4; i++) { ... }`: start, condition, step. Runs 4 times: 0, 1, 2, 3.
- `while (condition) { ... }`: checks first, runs while true. Use when you do not know how many rounds in advance.
- Forgetting to change the variable inside `while` gives an endless loop.

## Chunk 4: `for-in`, `break`, `continue`
Real app: going through cart prices: skip out-of-stock items, stop at an item over budget.
- `for (var p in prices) { ... }`: visits each item of a list, in order. Loop statement.
- `continue`: stop this round now, go to the next round.
- `break`: stop the whole loop now.
- Both are keywords, interview name **jump statements**. They act at once: lines below them in that round do not run.
- Analogy: `continue` = skip this song; `break` = turn off the playlist. In both cases the song does not play.
- Student mistake (2026-11-25): thought the `print` below `break` still runs. Fixed with a round-by-round trace table:

| `n` | `n == 3`? | `n == 5`? | What happens |
|---|---|---|---|
| 1 | no | no | print 1 |
| 2 | no | no | print 2 |
| 3 | yes, `continue` | skipped | next round, no print |
| 4 | no | no | print 4 |
| 5 | no | yes, `break` | loop ends, no print |

## Chunk 5: `do-while`
Real app: Retry button: try to connect at least once, retry until connected.
- `do { ... } while (condition);`: runs the body first, checks after.
- `while`: smallest number of runs is 0. `do-while`: smallest number of runs is 1.
- Syntax trap: `do-while` needs `;` after `while (...)`. A plain `while` does not.
- Analogy: `while` = guard checks your ticket before the ride; `do-while` = you ride first, then the guard asks "go again?".

```dart
var tries = 0;
var connected = false;
do {
  tries++;
  print("Try $tries: connecting...");
  if (tries == 3) connected = true; // pretend 3rd try works
} while (!connected);
print("Connected after $tries tries");
```

## Chunk 6: switch expression (Dart 3)
Real app: server sends an order status or an HTTP status code; the screen shows friendly text.
- A switch **statement** does something. A switch **expression** gives a value you can store.

```dart
var label = switch (status) {
  'placed'  => 'Order placed',
  'shipped' => 'On the way',
  _         => 'Unknown status',
};
```

| Part | Statement | Expression |
|---|---|---|
| One case | `case 'x':` | `'x' =>` |
| Fallback | `default:` | `_` (wildcard) |
| Between cases | new lines | commas |
| After `}` | nothing | `;` |

- Rule: a switch expression must be **exhaustive** (cover every possible value of the type).
- `bool` has only `true` and `false`, so two cases cover it and no `_` is needed.
- `int` and `String` have endless values, so `_` catches the rest. Without it, compile error:
  `The type 'int' isn't exhaustively matched by the switch cases since it doesn't match the pattern 'int()'.`
- Analogy: statement = a waiter you send to do a job; expression = a vending machine that must give an item for every button.
- Student mistake (2026-11-25): thought "every switch needs a default". Real rule: only a switch expression must cover every value, and `_` is one way to do that.

## Interview questions
Answers tracked in `../interview-bank.md` (D3-Q1 to D3-Q4).
1. What is the difference between `while` and `do-while`? Give a real case for `do-while`.
2. What is the difference between `break` and `continue`? What happens to the lines below them?
3. What is the difference between a switch statement and a switch expression in Dart 3? What does "exhaustive" mean?
4. When do you use `for`, `for-in` and `while`?

## Cross-stack view: control flow
- Neutral idea: every language has branches (if/switch) and loops (count, for-each, condition). The differences are in switch rules (fall-through, exhaustiveness) and which loop forms exist.
- Dart: `if`, switch statement and switch expression (Dart 3, exhaustive), `for`, `for-in`, `while`, `do-while`, `break`, `continue`. No implicit fall-through.
- Kotlin (Android): `if` is an expression; `when` replaces switch, can be an expression, must be exhaustive when used as one (`else` branch); `for (x in list)`, `for (i in 0 until 5)`, `while`, `do-while`.
- Swift (iOS): `switch` must always be exhaustive, even as a statement; no implicit fall-through (`fallthrough` keyword exists); no C-style `for`: use `for i in 0..<5`; `repeat { } while` is do-while.
- React Native / JavaScript / TypeScript: `switch` falls through when `break` is missing (classic bug); no switch expression (use an object map or ternary); `for...of` gives values, `for...in` gives keys (trap); `while`, `do...while`.
- Interview question a non-Flutter dev might ask: "In JavaScript, forgetting `break` in a switch runs the next case too. Does Dart have that bug?" Model answer: No. In Dart 3, a case that has code ends on its own, so there is no accidental fall-through. Empty cases can share one body (`case 'a': case 'b': ...`). Swift and Kotlin `when` also have no implicit fall-through. Dart 3 also adds switch expressions, which must be exhaustive, so a missing case is a compile error, not a silent bug.

## Exercises
Student solutions go in `../exercises/w01-d03.dart`. Run with `dart run exercises/w01-d03.dart` before asking for review.

Pre-submit checklist (do all 4 every time):
1. Run it.
2. Compare your output with the task, line by line, letter by letter.
3. Every variable you declared is used.
4. Every comment the task asks for is written.

1. **Delivery fee (`if` / `else if` / `else`).** `int cartTotal = 350;`. Fee rules: below 200 is 50, from 200 to 499 is 20, 500 and above is 0. Print `Delivery fee: 20`. Then change `cartTotal` to 150 and to 600, run each time, and write the three outputs in a comment.
2. **Order status (switch statement).** `var status = 'shipped';`. Cases: `'placed'` prints `Order placed`, `'packed'` prints `Packed`, `'shipped'` prints `On the way`, `'delivered'` prints `Delivered`. `default` prints `Unknown status`. In a comment, write what prints for `'cancelled'`.
3. **Same status, switch expression.** Rewrite exercise 2 as a switch expression stored in `var label`. Print `Status: On the way`. Then delete the `_` line, run, and copy the exact error into a comment. Put the `_` line back so the file runs.
4. **Times table and cart total (`for`, `for-in`, `continue`).** (a) Use a `for` loop to print the 5 times table from 1 to 5: `5 x 1 = 5` up to `5 x 5 = 25`. (b) `var prices = [120, 0, 80, 0, 300];` (0 = out of stock). Use `for-in` and `continue` to skip the zeros. Print `Total: 500`.
5. **Find a user (`for-in`, `break`).** `var names = ['Asha', 'Ravi', 'Meena', 'John'];`. Look for `Meena`. Print `Checked: Asha`, `Checked: Ravi`, then `Found Meena`, then stop. `John` must never appear. In a comment, write what `break` saved here.
6. **OTP timer and retry login (`while`, `do-while`).** (a) `var seconds = 3;`. Use `while` to print `3`, `2`, `1`, then `Resend OTP`. (b) `var attempts = 0; var loggedIn = false;`. Use `do-while`: each round add 1 to `attempts` and print `Attempt 1`, `Attempt 2`, and so on. Pretend login works on attempt 2. Stop when logged in or after 3 attempts. After the loop print `Logged in after 2 attempts`, or `Locked out` if not logged in. Then change the working attempt to 5, run, and write the output in a comment.
