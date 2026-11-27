# Week 1, Day 4: Functions

Status: presented in chat, student said "understood" (2026-11-26). Not marked taught (`/taught` needed).

## 1. Declaring a function
```dart
int addTax(int price) {
  return price + 18;
}
void sayHello() { print('Hello'); }
```
- Return type (`int`) = what is handed back. `void` = nothing returned.
- `return` ends the function at once. Lines below it never run (same as `break`/`continue`).
- `int x = sayHello();` is a compile error: `void` gives no value.
- Category: `return` keyword, `void` type name meaning "no value".

## 2. Positional and optional positional parameters
```dart
int total(int price, int qty) => price * qty;      // both required, order matters
String greet(String name, [String title = 'Mr']) => 'Hello $title $name';
String greet2(String name, [String? title]) => 'Hello ${title ?? ''}$name';
```
- Required first, `[ ]` last.
- Optional `[ ]` needs a default (`= value`, must be compile-time constant) or `?`.
- Without either: compile error, because the caller may skip it and a `String` cannot be null.

## 3. Named parameters `{ }`
```dart
String makeUser({required String name, int age = 18, bool isAdmin = false}) =>
    '$name, $age, admin: $isAdmin';
makeUser(name: 'Ash', age: 30);
```
- `required` = caller must pass it. No default, no `?` needed.
- Without `required`: needs default or `?`.
- Call form `name: value`; order does not matter.
- Flutter: `Text('Hi', maxLines: 2)`, `Padding(padding: ..., child: ...)`.

## 4. Arrow syntax `=>`
```dart
int double2(int n) => n * 2;     // same as { return n * 2; }
```
- One expression only. Braces `{ }` and statements (`print` lines) are not allowed after `=>`.
- Flutter: `String get title => 'Cart';`

## 5. Functions as values, anonymous functions
```dart
void sayHi() => print('Hi');
var action = sayHi;        // stores the function, no call
action();                  // calls it: prints Hi
var double3 = (int n) => n * 3;   // anonymous function
void runTwice(void Function() job) { job(); job(); }
runTwice(() => print('tick'));    // tick twice
```
- `sayHi` = the function value. `sayHi()` = call now.
- `print(action)` prints closure text, not a call.
- Callback = function passed in to be called later. Flutter: `onPressed: () => ...`.

## Interview questions
1. What is the difference between positional and named parameters? Model answer: positional = order decides which value goes where, `[ ]` makes them optional with default or `?`. Named = caller writes `name: value`, order free, `required` forces a value. Named is used in Flutter widgets because the call reads like a sentence. Consequence: a missing required named param is a compile error.
2. Why does `int x = voidFunc();` fail? Model answer: `void` means no value is returned, so there is nothing to assign to `int`. Compile error, caught before run.
3. What is `=>` and when can't you use it? Model answer: short form of `{ return expr; }`. Only one expression. Not for multiple statements.
4. What is a callback? Model answer: a function passed as a value and called later by someone else. Flutter `onPressed` is an example.

## Cross-stack view
- Concept (language-neutral): functions as first-class values; callbacks; named/default arguments.
- Flutter/Dart: `=>`, `{ required ... }`, `void Function()` type, `onPressed: () => ...`.
- Native Android (Kotlin): lambdas `{ x -> x * 3 }`, named args `fun f(name: String = "x")`.
- Native iOS (Swift): closures `{ $0 * 3 }`, argument labels `f(name: "Ash")`.
- React Native (JS/TS): arrow functions `(x) => x * 3`, object parameter `({name, age = 18})`.
- Interview (non-Flutter dev): "How do you pass optional config to a function in Dart, compared to Kotlin default args?" Model answer: Dart uses named parameters in `{ }` with `required` or defaults; Kotlin uses default values on named params; both let the caller skip optional ones.
