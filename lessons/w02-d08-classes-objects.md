# Week 2, Day 8: Classes and objects

Taught live in chat 2026-12-04 and 2026-12-05. Student said "understood" on 2026-12-05.

## 1. Class, fields, object
- `class` (keyword) makes a blueprint. A **field** is data each object holds.
- `User()` builds one **object** from the blueprint. The class is the house plan; the object is one house.
- **class** = blueprint, and also a **type** (like `int`, `String`), so you can write `User a`.
- **object** = one real thing in memory. **instance** = the same thing, said with "of": "`a` is an instance of `User`".
- Each object keeps its own field values: changing `b.name` never touches `a.name`.
- A class sits **outside** `main`, like a function.
- Null safety: a non-nullable field needs a starting value. `String name;` alone is a **compile error**: `Field 'name' should be initialized because its type 'String' doesn't allow null.` Fixes from Week 1: `String name = '';`, `String? name;`, `late String name;` (constructors come on Day 9).
- App use: `User`, `Product` models.

```dart
class User {
  String name = '';
  int age = 0;
}

void main() {
  User a = User();
  User b = User();
  a.name = 'Ann';
  b.name = 'Raj';
  print(a.name); // Ann
  print(b.name); // Raj
}
```

## 2. Methods
- A **method** is a function inside the class braces. It can read the object's own fields directly.
- Call with a dot **and** `()`: `p.total()`. Without `()` you get the function itself (`Closure: ...`), same as `.toList` without `()`.
- If the class `}` closes before the method, the method is a plain top-level function with no object: **compile error** (`Undefined name 'price'`, `The method 'total' isn't defined for the type 'Product'`).

```dart
class Product {
  int price = 0;
  int qty = 0;

  int total() {
    return price * qty;
  }
}
// a: 50 x 2 -> a.total() = 100; b: 5 x 4 -> b.total() = 20
```

### Compile error or run time? (sorting rule)
- **Compile error**: the code itself is wrong: a name does not exist, or a type has no such member. Dart refuses before the program starts; nothing runs.
- **Run-time crash**: the program was running, then a **value** broke it (null with `!`, index out of range).
- Ask: "Is the code wrong, or only the value at that moment?"

## 3. `this`
- `this` (keyword) = the object you are inside right now.
- Inside a method, a plain name means the **closest** one: a parameter hides a field with the same name.
- `name = name;` assigns the parameter to itself. The field does not change. **No error, no warning** (`dart analyze`: "No issues found!"): a silent bug.
- Fix: `this.name = name;`, or give the parameter another name (`cityName`). The `this.` form is the Flutter standard.

```dart
class User {
  String city = 'Kochi';

  void move(String city) {
    this.city = city;  // without this.: city stays 'Kochi'
  }
}
```

## 4. Private fields, getters, setters
### 4a. Private `_`
- A name that starts with `_` is private to its **file** (library), not to its class.
- From another file: compile error `The setter '_balance' isn't defined for the type 'Wallet'.`
- In the same file, `main` can still read and write `_balance`. Real apps put each class in its own file.

### 4b. Getter (`get`)
- `int get balance => _balance;` gives read-only access to a private field.
- Read it like a field, **no** `()`: `w.balance`. `w.balance()` is a compile error: `'balance' isn't a function or method and can't be invoked.`
- A getter alone means read-only: `w.balance = 50;` is a compile error (`The setter 'balance' isn't defined ...`).
- Change the value through a method with rules (`deposit`).

### 4c. Setter (`set`)
- `set age(int value) { ... }` is written to **like a field** (`u.age = 25`) but runs code, so it can guard the value.
- Call with `=`, never `()`: `u.age(25)` is a compile error.
- Only `print` lines make output. Setting a value prints nothing (unless the setter itself prints). A `print` shows the value **at that line**.

```dart
class User {
  int _age = 0;

  int get age => _age;

  set age(int value) {
    if (value < 0) {
      print('Age cannot be negative');
      return;
    }
    _age = value;
  }
}

void main() {
  User u = User();
  u.age = 10;
  u.age = -5;     // prints: Age cannot be negative
  print(u.age);   // 10
  u.age = 20;
  print(u.age);   // 20
}
```

| | Write it | Call it |
|---|---|---|
| field | `int age = 0;` | `u.age`, `u.age = 5` |
| method | `int total() { ... }` | `p.total()` |
| getter | `int get balance => _balance;` | `w.balance` (no `()`) |
| setter | `set age(int value) { ... }` | `u.age = 25` (no `()`) |

## Exercises
See `exercises/w02-d08.dart` (6 exercises).

## Interview questions
1. What is the difference between a class, an object and an instance? Give an app example.
2. What is a method? What goes wrong if the method sits outside the class braces: compile time or run time?
3. What does `this` mean? What happens with `name = name;` inside a method that has a `name` parameter?
4. How do you make a field private in Dart? Is it private to the class or to the file?
5. Getter vs setter vs method: how do you call each, and why use a private field with a getter and a setter instead of a public field?

## Cross-stack view
- Concept: a class bundles data (fields/properties) and behaviour (methods). Encapsulation hides the data and exposes controlled read and write access, so every rule (no negative balance) lives in one place.
- Flutter/Dart: `class`, fields, methods; `_name` = private to the file (library); `get`/`set` for computed or guarded access. Every Flutter widget is a class (Week 4).
- Kotlin/Compose: `class User { var name = "" }`; `private` is private to the **class** (not the file); properties have custom accessors: `var age: Int = 0; set(value) { if (value >= 0) field = value }`; `private set` makes a read-only public property.
- Swift/SwiftUI: `class` (reference) and `struct` (value, preferred in SwiftUI); `private` (enclosing scope), `fileprivate` (file: the closest match to Dart's `_`); computed properties `var balance: Int { _balance }`; `private(set) var balance`; `didSet` for side effects.
- React Native (JS/TS): ES classes; `#balance` is a real private field, `get balance()` and `set age(v)`; TypeScript `private` is checked only at compile time. Modern RN code mostly uses plain objects and hooks instead of classes.
- Non-Flutter dev asks: "Dart has no `private` keyword. How do you hide a field, and how is that different from Kotlin's `private`?" Model answer: prefix the name with `_`. Dart privacy is per library (in practice per file), so other code in the same file can still access it, unlike Kotlin's class-level `private`; Swift's `fileprivate` is the closest match. To expose it safely, add a getter for reading and a method or setter that validates writes, so the class owns its rules.
