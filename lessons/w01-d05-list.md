# Week 1, Day 5: List

Taught live in chat 2026-12-01 and 2026-12-02. Student said "understood" 2026-12-02.

## 1. Creating a List, index, length
- `List<String> songs = ['a', 'b', 'c'];` holds items in order. Anything in quotes is a String (`"787.9"` too).
- Index starts at 0. `songs[0]` is the first item. `length` is the count; the last index is `length - 1`.
- `songs[length]` is a run-time error (RangeError).
- App use: a list of products, todo items, songs.

## 2. Changing a List
- `add(x)` end, `insert(i, x)` at index, `remove(x)` first match by value, `removeAt(i)` by index, `contains(x)` gives bool.

## 3. Looping a List
- `for-in` when only the item matters; indexed `for (var i = 0; i < songs.length; i++)` when the number matters.
- `i <= songs.length` goes out of range: run-time error.

## 4. `where`, `map`, `fold`
- These are Iterable methods: they work on a List of any type and on a Set, not only Strings.
- `where((x) => test)` keeps items for which the callback is true. Result can be shorter. Add `.toList()`.
- `map((x) => newValue)` changes every item. Same length; type can change (`List<String>` to `List<int>`). Add `.toList()`.
- `fold(start, (sum, x) => newSum)` turns the list into one value. Start value counts: `fold(10, ...)` begins at 10.
- None of them changes the original list.

```dart
var cheap = prices.where((p) => p < 100).toList();
var labels = prices.map((p) => '₹$p').toList();
int total = prices.fold(0, (sum, p) => sum + p);
```

## Interview questions
1. What is the difference between `where` and `map`? Give an app case and what each returns.
2. Why do you need `.toList()` after `where` or `map`? What do you see without it?
3. `fold` with start 0 vs start 10: what changes and why?
4. What happens with `list[list.length]`, compile time or run time? Name the error.
5. Do `where`/`map`/`fold` change the original list?

## Cross-stack view
- Concept: ordered collection plus transform pipelines (filter, transform, reduce) that leave the source unchanged.
- Flutter/Dart: `List`, `where`/`map`/`fold`; `ListView.builder` renders a list (Month 1 Week 4).
- Kotlin/Compose: `List`, `filter`/`map`/`fold`; `LazyColumn`.
- Swift/SwiftUI: `Array`, `filter`/`map`/`reduce`; `List`/`ForEach`.
- React Native (JS): `Array`, `filter`/`map`/`reduce`; `FlatList`.
- Non-Flutter dev asks: "Is `where` lazy in Dart?" Model answer: yes, `where` and `map` return a lazy Iterable that runs when you iterate or call `toList()`. Kotlin's `filter`/`map` on a List are eager; Kotlin `Sequence` is lazy.
