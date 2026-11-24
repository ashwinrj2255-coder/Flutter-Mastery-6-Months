# Week 1, Day 2: Operators

Status: all 5 chunks taught live in chat on 2026-11-23/24. Student said "yes understood" on 2026-11-24. Exercises given 2026-11-24.

## Warm-up fix (Chunk 0): Day 1 partial answers
- `var` vs `dynamic`: `var` infers the type from the first value and locks it; mistakes are caught before the app runs. `dynamic` turns off type checking; mistakes appear only at run time, as crashes.
- `??` vs `!`: `??` means "if null, use this instead", so the result is never null. `!` means "trust me, it is not null"; if wrong, the app crashes at run time.

## Chunk 1: Arithmetic
Real app: shopping cart.
- `+ - *` as usual.
- `/` always gives a `double` (`10 / 2` is `5.0`). `int total = 10 / 2;` is a compile-time error: a `double` cannot go into an `int`.
- `~/` divides and drops everything after the decimal point (truncates, never rounds): `10 ~/ 4` is `2`, `3 ~/ 4` is `0`.
- `%` is the remainder: `10 % 4` is `2`.
- Real use: 10 products, 4 per row: `10 ~/ 4` = 2 full rows, `10 % 4` = 2 left for the last row.
- Python: Python's `//` is Dart's `~/`.

## Chunk 2: Assignment shortcuts
Real app: cart badge count.
- `x += 2` is `x = x + 2`; same for `-=`, `*=`. `x++` is `x = x + 1`; `x--` is `x = x - 1`.
- They change the variable, so they need `var` or a typed variable, never `final`/`const`.

## Chunk 3: Comparison and logical
Real app: age check at signup, enabling the Login button.
- `== != > < >= <=` always give a `bool`. `=` stores a value; `==` asks "equal?".
- `&&` AND (both true), `||` OR (at least one true), `!` NOT (flips a bool).
- `!` before a bool is NOT. `!` after a nullable value is the null promise from Day 1.

## Chunk 4: Ternary vs `??`
Real app: stock label on a product.
- Ternary: `condition ? valueIfTrue : valueIfFalse`. Three parts, always a colon.
- `??`: `value ?? fallback`. Two parts, no colon, checks only for null.
- `a ?? b` is a short form of `a != null ? a : b`.
- Python: `x if cond else y`.

## Chunk 5: `is`, `is!`, `as`
Real app: data arriving from a server as `dynamic`.
- `is` / `is!`: type test operators, give `true`/`false`, safe. Inside `if (x is String)`, Dart treats `x` as a `String`.
- `as`: type cast operator. A promise to Dart. If wrong, `TypeError` at run time. Check with `is` first.
- Naming: keywords (reserved words) and operators (they do a job). In interviews use the job name.
- Why `as` exists: in real apps the type is not visible in code (server, storage, input).

## Interview questions
Answers tracked in `../interview-bank.md` (D2-Q1 to D2-Q4).
1. What is the difference between `/` and `~/`? What does `10 ~/ 4` give?
2. What is the difference between the ternary `? :` and `??`?
3. What is the difference between `is` and `as`, and what happens if `as` is wrong?
4. What does `!` mean in Dart? (It has two meanings: say both.)

## Cross-stack view: operators and type checks
- Neutral idea: operators combine values; integer division, remainder and "pick a value by condition" exist in nearly every language. Type checks and casts ask "what is this value really?" and a wrong cast is a run-time failure.
- Dart: `~/`, `%`, `? :`, `??`, `is`, `as`.
- Kotlin (Android): `/` on two `Int`s is integer division, `%`, `if` as an expression (no `? :`), `?:` Elvis, `is`, `as` (throws) and `as?` (null on failure).
- Swift (iOS): `/` on two `Int`s is integer division, `%`, `? :`, `??`, `is`, `as?` (safe), `as!` (crashes).
- React Native / TypeScript: `/` is always floating point (use `Math.floor(a / b)`), `%`, `? :`, `??`, `typeof` / `instanceof` for checks; `as` is only a compile-time hint, no run-time check.
- Interview question a non-Flutter dev might ask: "What is the safe version of a type cast in your language?" Model answer: Kotlin has `as?` and Swift has `as?`, which give `null`/`nil` on failure. Dart has no `as?`: check with `is` first, then use the value (Dart promotes the type), or use `as` only when sure; a wrong `as` throws `TypeError`.

## Exercises
Student solutions go in `../exercises/w01-d02.dart`. Run with `dart run exercises/w01-d02.dart` before asking for review.

1. Cart total: `int price = 250; int qty = 3;`. Print `Total: 750`. Then apply `double discount = 0.1;` and print `After discount: 675.0`. Use only operators from today.
2. Grid rows: 10 products, 4 per row. Print `Full rows: 2` and `Left over: 2` using `~/` and `%`. Then make `/` give a result and read what type it has (print `10 / 4`).
3. Cart badge: `var count = 0;`. Use `+=`, `++`, `--`, `*=` at least once each. Print the final value and say in a comment how you got it.
4. Login button: `bool emailFilled`, `bool passwordFilled`, `bool agreed`. Print whether the button is enabled (`emailFilled && passwordFilled && agreed`) and whether the screen should show a warning (`!agreed`).
5. Ternary: `int score`. Print `Pass` or `Fail` (pass mark 40). Then use `??` with `String? nickname` to print `Hello, Guest` when null. Two different operators, two different lines.
6. Type check: `dynamic data = 42;`. Print whether it is a `String` and whether it is an `int` using `is`. Then write an `if (data is int)` that prints `data + 1`. Last, see the real error: add a line `String s = data as String;`, run it, and write the exact error text in a comment.
