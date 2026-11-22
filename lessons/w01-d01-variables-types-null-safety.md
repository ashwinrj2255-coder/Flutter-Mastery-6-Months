# Week 1, Day 1: Variables, types, null safety

Date written: 2026-11-22
Status: all 4 chunks taught live 2026-11-22, student said "understood". Exercises given 2026-11-22 (exercise 4 replaced: operators `/`, `~/`, `%` belong to Day 2, not yet taught). All 5 submitted and reviewed, complete 2026-11-23 (about 10 review rounds; common slips: `??` vs ternary, missing `()`, skipping non-blocking feedback).

## Setup
Run `dart create day1`, then `cd day1`. Write code in `bin/day1.dart`. Run with `dart run`.

## Concepts

```dart
void main() {
  // Explicit types
  int age = 25;
  double price = 9.99;
  String name = 'Ravi';
  bool isStudent = true;

  // Type inference
  var city = 'Chennai';   // inferred as String
  // city = 5;            // ERROR: type is fixed after inference

  // final = set once at runtime, const = known at compile time
  final now = DateTime.now();
  const pi = 3.14159;

  // String interpolation
  print('$name is $age years old');
  print('Next year: ${age + 1}');
}
```

### Null safety
By default a variable cannot be null. Add `?` to allow it.

```dart
String a = 'hi';
// a = null;            // ERROR
String? b = null;       // OK

print(b?.length);       // ?. -> null if b is null, no crash
print(b ?? 'default');  // ?? -> use 'default' if b is null
// print(b!.length);    // ! -> "trust me, not null". Crashes if wrong

late String c;          // promise: I will assign before use
c = 'ready';
```

## Interview questions
Answers are tracked in `../interview-bank.md` (IDs D1-Q1 to D1-Q4).

1. What is the difference between `final` and `const`?
2. What is the difference between `var` and `dynamic`?
3. What does `?`, `??`, `?.` and `!` do?
4. When would you use `late`?

## Cross-stack view: null safety
- Neutral idea: a "no value" state is a common source of crashes. Modern languages make the compiler force you to handle it, instead of crashing at runtime.
- Dart: `String?`, `?.`, `??`, `!`.
- Kotlin (Android): almost identical: `String?`, `?.`, `?:` (Elvis), `!!`.
- Swift (iOS): Optionals: `String?`, `if let`, `guard let`, `??`, `!` (force unwrap).
- React Native / TypeScript: `string | null`, optional chaining `?.`, `??`, with `strictNullChecks`. Plain JavaScript has no compile-time check.
- Java (old Android): no compile-time check, so `NullPointerException` was the classic crash.
- Interview question a non-Flutter dev might ask: "How does your language prevent null crashes?" Model answer: the type system separates nullable and non-nullable types, so the compiler rejects code that uses a possibly-null value without checking. `!` / `!!` opt out of that safety and bring back the crash risk.

## Exercises
Student solutions go in `../exercises/w01-d01.dart`.

1. Store your name, age and height in variables. Print: `Name: X, Age: Y, Height: Z`.
2. Declare `String? nickname` as null. Print `Nickname: none` using `??`.
3. Make a `const` and a `final` variable. Try to reassign both. Read the error messages.
4. Given `int a = 7; int b = 2;`, print `a / b`, `a ~/ b` and `a % b`. Explain each result.
5. Write `String? s = 'hello';`. Print its length safely, then print it uppercase safely.
