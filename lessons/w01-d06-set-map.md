# Week 1, Day 6: Set and Map

Taught live in chat 2026-12-03. Student said "understood" the same day.

## 1. Set
- `{ }` with plain values makes a `Set`. `[ ]` makes a `List`.
- A Set holds each value once. Duplicates are dropped silently, in the starting values too and on `add`.
- `add(x)` ignores a value that is already there. `contains(x)` gives bool. `length` counts unique values.
- No index: `ids[0]` is a compile error. Loop with `for-in`, check with `contains`.
- App use: unique tags on a post, ids already seen.

```dart
var tags = {'dart', 'flutter', 'dart'};   // {dart, flutter}
tags.add('mobile');
print(tags.contains('dart'));             // true
```

## 2. Map
- `{ 'key': value }` pairs. Type `Map<KeyType, ValueType>`; `Map<String, int>` has String keys.
- Read: `m['Raj']`. Add or update: `m['Meena'] = 90;` (new key adds, existing key replaces). Delete: `m.remove('Ann')`. `length` counts pairs.
- Keys are unique, values can repeat.
- App use: user profile, settings (`settings['darkMode'] = true`).

## 3. Lookup returns a nullable value
- `m['missing']` gives `null`, no error. Its type is `V?` (`int?` for `Map<String, int>`), because Dart cannot prove the key exists.
- `int n = m['x'] ?? 0;` fallback. `int? n = m['x'];` keep nullable. `int n = m['x']!;` promise: crashes with `Null check operator used on a null value` if the key is missing.
- `!` does not make a value non-null. It is a promise that can be false.

## 4. Looping a Map
- `m.keys` (keys only), `m.values` (values only): both are Iterable, so `fold`/`where`/`map` work on them. A Map itself has no `fold`.
- `m.entries`: each `e` is one pair: `e.key`, `e.value` (singular, no `()`).
- `m.keys` and `m.values` (plural) belong to the whole map.

```dart
for (var e in scores.entries) {
  print('${e.key}: ${e.value}');
}
int total = scores.values.fold(0, (sum, v) => sum + v);
```

## Exercises
See `exercises/w01-d06.dart` (6 exercises).

## Interview questions
1. What is the difference between a `List` and a `Set`? Give an app case and what goes wrong if you use `[0]` on a Set.
2. What is a `Map`? What does `map['key']` return when the key does not exist, and what is its type?
3. `int n = stock['apple'];` does not compile. Why, and give two safe fixes.
4. What does `stock['kiwi']!` do when `kiwi` is missing? Compile time or run time, and what is the error?
5. How do you loop over a Map to print `name: value`? What is the difference between `keys`, `values` and `entries`?

## Cross-stack view
- Concept: a collection of unique values (Set) and a dictionary from unique keys to values (Map), where a lookup can find nothing.
- Flutter/Dart: `Set`, `Map<K, V>`; lookup is `V?`; handle with `??`, `?.`, `!`. JSON from an API arrives as `Map<String, dynamic>` (Week 11).
- Kotlin/Compose: `Set`, `Map`; `map[key]` is `V?`; `map.getValue(key)` throws if missing; `?:` is the fallback.
- Swift/SwiftUI: `Set`, `Dictionary`; `dict[key]` is `V?`; `??` fallback; `!` force unwrap crashes.
- React Native (JS): `Set`, `Map` or plain object; a missing key gives `undefined`, with no type warning in plain JS (TypeScript flags it only with `noUncheckedIndexedAccess`).
- Non-Flutter dev asks: "Why does a Dart map lookup return nullable instead of throwing?" Model answer: the key may not exist, so Dart makes absence part of the type (`V?`) and the compiler forces you to handle it with `??`, a null check, or `!`. A missing key is a normal case, not an error. Kotlin and Swift do the same; Python's `d['x']` raises `KeyError` instead.
