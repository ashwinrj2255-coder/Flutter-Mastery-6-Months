# Q&A Notes

Questions the student asks in Q&A sessions, with short answers, grouped by topic. Search with Cmd+F. Append new entries under the right topic heading.

## Dart basics

### 2026-11-26 | Month 1, Week 1, Day 4, Chunk 3 (named parameters `{ }`, `required`)
**Q:** I understood until "you cannot know until you open the function"; after that it got confusing.
**A:** Positional parameters work like seats in a row: the value goes to seat 1, 2, 3 by order, so you must remember the order. Named parameters in `{ }` are like a form with labels: the caller writes `name: 'Ash'`, so the call explains itself and the order is free. `required` = must be given; `int age = 18` = default used when skipped. Example: `makeUser(name: 'Ash')` gives `Ash, 18`. Check question given: what does `makeUser(age: 25);` do and why (expected: compile error, name is required).
**Follow-up (2026-11-26):** Asked if `{ }` means order inside `( )` no longer matters. Answer: yes for named values, because each value carries its label. Order matters only for positional values.
**Follow-up (2026-11-26):** Asked if a named parameter with a fallback is null. Answer: no. A default (`int age = 18`) is the value used when skipped. A nullable one without default (`String? nickname`) becomes `null` when skipped.
**Follow-up (2026-11-26, parked for later):** Asked what `get` means in `String get title => 'Cart';`. Short answer: a getter, read like a variable, computed by code each read. Full teaching: Week 2 (classes). Status: parked for later.

### 2026-11-26 | Month 1, Week 1, Day 4 (anonymous functions, callbacks; chunk not confirmed in MEMORY.md)
**Q:** I understood storing a function in a variable and calling it, but not the anonymous function.
**A:** A named function has a name when created. An anonymous function has no name; it is written where needed. `var double2 = (int n) => n * 2;` stores an anonymous function in `double2`, so the variable name is its only name. `runTwice(() => print('Hi'))` passes a function as input; `runTwice` calls it twice. Check question given: what is the name of the function in `runTwice(() => print('Hi'));`?
**Follow-up (2026-11-26):** Asked if `runTwice` is the function name. Answer: yes, `runTwice` is the named function being called. The `() => print('Hi')` passed in is the anonymous one, which has no name.
**Follow-up (2026-11-26):** Asked what `void Function() job` means, and thought a named function sits inside another. Answer: `job` is only a parameter name (a box). `void Function()` is its type: a box that holds a function taking no input and returning nothing. No named function is inside `runTwice`; the anonymous function is put into the box when called. Student had not seen `void Function()` before; it was not taught in chat.
**Follow-up (2026-11-26):** Asked what "label" means in "named parameters". Answer: the name before the colon in a call (`name:` in `name: 'Ash'`), like a sticker on a box telling which parameter the value belongs to.

### 2026-11-24 | Month 1, Week 1, Day 2, Exercise 3 (printing on one line)
**Q:** How do I print the results in one straight line, left to right, instead of one under the other?
**A:** `print` always ends with a new line, like pressing Enter, so each call starts a new line. To get one line, build one String and print it once: start with `var line = "$count";`, then after each step add `line += " $count";` (`+=` on a String glues text onto the end), and finally call `print(line);`. Note: Exercise 3 only asks for the final value plus a comment explaining how you got it.

### 2026-11-24 | Month 1, Week 1, Day 2, Exercise 1 (cart total with discount)
**Q:** What is the formula to find the price after discount when quantity, price and discount are given?
**A:** Step 1: total = price x quantity. Step 2: discount amount = total x discount (0.1 means 10%). Step 3: final = total - discount amount. Short form: final = total x (1 - discount). Example: total 200, discount 0.1, so 20 off and the final price is 180. Apply the discount to the total, not to one item's price. Student wrote the Dart line themselves.

### 2026-11-24 | Month 1, Week 1, Day 2, Chunk 5 (`as`, why use it)
**Q:** Why would anyone use `as`? In `dynamic x = "hello"; x as String` we can see it is a String, and `x as int` will obviously crash.
**A:** The lesson example is a toy, so the value is visible. In real apps the value comes from outside (a server, storage, user input) and arrives as `dynamic`, so neither you nor Dart can see it in the code. `as` is your promise to Dart: "I know this is an int" (like `!` for null). If the promise is wrong, it crashes at run time. The `x as int` line is there to show that crash, not as something to write. Safer: check with `is` first.

### 2026-11-24 | Month 1, Week 1, Day 2, Chunk 5 (`is`, `is!`, `as`)
**Q:** Are `is`, `is!` and `as` called keywords or operators?
**A:** Both, because the two names answer different questions. "Keyword" says what they are: words Dart reserves for itself, which you cannot use as variable names. "Operator" says what job they do: they work on a value and give a result, like `+`. In an interview, use the job name: `is` and `is!` are type test operators (they give `true` or `false`), and `as` is the type cast operator (it treats a value as a given type).

### 2026-11-23 | Month 1, Week 1, Day 2, Chunk 1 (arithmetic, `~/`)
**Q:** `10 ~/ 4` is 2.5. How does Dart pick 2 and not 3, when both are the same distance from .5?
**A:** `~/` does not round. It cuts off (truncates) everything after the decimal point, so 2.5, 2.75 and 2.99 all become 2. Like buying 4-rupee chocolates with 10 rupees: you get 2 whole ones and the shop never gives a third. `3 ~/ 4` is 0. The leftover is what `%` gives (`10 % 4` is 2).

### 2026-11-23 | Month 1, Week 1, Day 1 (`late`, second example)
**Q:** Can you give a better `late` example with another scenario?
**A:** Shopping app greeting after login: `late String userName;` is set in `onLoginSuccess(name)` and read in `showGreeting()`. Order matters: login first prints `Hello Ashwin`; reading before login throws `LateInitializationError`. Plain Dart, no Flutter classes needed. Benefit over `String?`: no `?` or `!` needed after the value is set.

### 2026-11-23 | Month 1, Week 1, Day 1 (`late`, login example)
**Q:** In a login screen with email and password, the two TextEditingControllers are used later, now, or always: is this the right idea?
**A:** Yes. Two `late` controllers: declared at the top, created when the screen opens (`initState`), used while the screen is open (typing, Login button), cleaned up when it closes (`dispose`, parked for Week 4). Lifetime = as long as the screen is open, not forever.

### 2026-11-23 | Month 1, Week 1, Day 1 (null safety, `late`)
**Q:** Can you give a real mobile app scenario where `late` is useful?
**A:** Login screen: a `TextEditingController` for the email box can only be created when the screen opens (`initState`). Declare `late TextEditingController emailController;` at the top, create it in `initState`, then use it without `?` or `!`. Also: `late final data = loadBigData();` runs only on first use (lazy init). Classes, `initState` and controllers are **parked for later**: Week 2 and Week 4.

### 2026-11-22 | Month 1, Week 1, Day 1 (explicit vs implicit)
**Q:** Are values we receive from APIs implicit?
**A:** No. Explicit vs implicit is about how the variable is declared (type written or inferred), not where the value comes from. API values can go into either kind of variable. API data often arrives as `dynamic` (JSON); that is **parked for later**, Week 11 (REST APIs and JSON).

### 2026-11-22 | Month 1, Week 1, Day 1 (variables and types)
**Q:** What do explicit and implicit type mean?
**A:** Explicit: you write the type (`int age = 20;`). Implicit: you leave it out and Dart infers it (`var age = 20;`, `final x = 5;`). This is type inference. In both cases the type is locked once set; only who wrote it differs.

### 2026-11-22 | Month 1, Week 1, Day 1 (null safety, `late`)
**Q:** Can you give an example of `late` crashing if read before it is set, and how Flutter uses it?
**A:** `late String city;` promises "not null, I will set it before use". Setting then reading works. Reading first throws `LateInitializationError: Field 'city' has not been initialized` at run time. `late` and `!` are both promises to Dart; a wrong promise crashes. Flutter uses `late` for things created after the screen starts (controllers, animations): **parked for later**, Week 4 (screens) and Week 6 (animations).

### 2026-11-22 | Month 1, Week 1, Day 1 (null safety, `!`)
**Q:** When would `!` be needed? If a value is 100% not null, why is the type `String?` in the first place?
**A:** The type describes what Dart can prove, not what the developer knows. When data comes from somewhere Dart cannot see (Map lookup, form field, server), the type must be nullable. Example: `int? age = ages['ash'];` is nullable because the key might not exist; `age! + 1` is the developer's promise. If wrong, the app crashes at run time (`ages['john']!`). Prefer `?.` and `??`; use `!` only when truly sure. Maps taught later in Week 1.

### 2026-11-22 | Month 1, Week 1, Day 1 (null safety, `?.`)
**Q:** For nullable types, do we use `?.length` to get the length?
**A:** Yes. For a `String?` (may be null), a plain `.length` is a compile error; `?.length` calls it only if there is a value and gives `null` otherwise (result type is `int?`). For a non-nullable `String`, use a plain `.`.

### 2026-11-22 | Month 1, Week 1, Day 1 (var and types)
**Q:** If `var a = "ash";`, does `a = a + 123;` work?
**A:** No. Dart gives an error because a `String` cannot be added to an `int`. `a = a + "123";` works (String + String, result `"ash123"`, type still `String`), and so does `a = "$a 123";`. Same rule: the value can change, the type cannot.

### 2026-11-22 | Month 1, Week 1, Day 1 (var, final, const in real code)
**Q:** In real Dart/Flutter code I mostly see `final` in classes and `const` in UI, but never `var`. Why?
**A:** Most values are set once, so developers prefer the strictest keyword: `final` by default, `const` for fixed values, `var` only for values that really change (counters, running totals, loop variables, usually inside functions). `final` fields in classes: Week 2. Why `const` widgets help speed: **parked for later**, Week 17 (performance).

### 2026-11-22 | Month 1, Week 1, Day 1 (var, final, const)
**Q:** Can `var` also accept run-time values like `DateTime.now()`?
**A:** Yes. `var t = DateTime.now();` works (type inferred as `DateTime`), and `t` can later get a new `DateTime`. Only `const` refuses run-time values. Difference between `var` and `final` here: `var` can be reassigned (same type), `final` cannot.

### 2026-11-22 | Month 1, Week 1, Day 1 (final vs const)
**Q:** An example showed `final name = 'Ashwin';` (a known value), but it was said a final value can be unknown until the app runs. Contradiction?
**A:** No. "Can be unknown" means "is allowed to be", not "must be". `final` accepts both known values (`'Ashwin'`) and run-time values (`DateTime.now()`). `const` accepts only values known before the app runs. The difference is what each one accepts: final is the wide door, const the narrow door.

### 2026-11-22 | Month 1, Week 1, Day 1 (final vs const)
**Q:** If `final` cannot change, doesn't `DateTime.now()` return a new value each time? (`final now = DateTime.now();`)
**A:** `DateTime.now()` is called once on that line and its result is stored in `now`; `final` only forbids giving `now` a second value. The clock moves on, but `now` keeps the first time (like a photo of a clock). Calling `DateTime.now()` again needs a new variable. The value is only known at run time, which is why `final` works here and `const` would not (const explained in the teaching session).

### 2026-11-22 | Month 1, Week 1, Day 1 (variables, moving to final vs const)
**Q:** What does "normal variables can change" mean? Is `var name = "ash";` changeable only to another String?
**A:** Yes. A normal variable can get a new value later, but the type stays fixed (`name = "rahul";` works, `name = 25;` is an error). This is the contrast with `final` and `const`, whose value is set once and never reassigned. Details of `final`/`const` are taught next in the teaching session.

### 2026-11-22 | Month 1, Week 1, Day 1, Chunk 1 (variables and types)
**Q:** Does `flutter build apk --release` do the AOT process?
**A:** Yes. It is a terminal command (not a function). It AOT-compiles Dart to native code, packages the app and assets into an `.apk`, and signs it. `flutter run` uses JIT with hot reload instead. Release flow is **parked for later**: Month 5, Week 20.

### 2026-11-22 | Month 1, Week 1, Day 1, Chunk 1 (variables and types)
**Q:** How do I answer "what are AOT and JIT, why, where, how" professionally in an interview?
**A (model answer):** Dart has two modes. JIT compiles code in small pieces while the app runs (Dart VM), used in debug mode; it enables hot reload (changed code injected into the running app, state kept). AOT compiles the whole program to native machine code before running, used for release builds (`flutter build apk --release`); benefits: fast startup, smooth predictable performance, required on iOS devices (JIT not allowed). Trade-off: JIT = fast dev workflow, slower runtime; AOT = fast app, no hot reload. Follow-ups: debug is JIT; debug is slower than release; hot reload does not work in release (no VM compiling at runtime). Cross-stack: Android ART uses JIT + AOT; Swift is AOT only; React Native uses Hermes bytecode.

### 2026-11-22 | Month 1, Week 1, Day 1, Chunk 1 (variables and types)
**Q:** Does hot reload use interpreted mode and the full app use compile time?
**A:** Close. Release apps use AOT (ahead-of-time) compilation: the whole program is compiled before running. Development and hot reload use JIT (just-in-time) compilation: code is compiled in small pieces when needed, and hot reload injects changed code into the running app. Dart is compiled in both; only the timing differs. Python is interpreted.

### 2026-11-22 | Month 1, Week 1, Day 1, Chunk 1 (variables and types)
**Q:** Does "compiled" mean the whole program runs at once or line by line? (Also: type inference was new to the student.)
**A:** Compiled means the whole program is translated to machine code first, then it runs (translating a whole book first). Interpreted means translated line by line while running (Python). Dart does both: fast development mode (hot reload) and full compile for release apps. `var` is a keyword that tells Dart to infer the type; it does not itself name a type.

### 2026-11-22 | Month 1, Week 1, Day 1, Chunk 1 (variables and types)
**Q1:** Is `var` a type like `int`, or does it have another name?
**A1:** `var` is a keyword, not a type. It asks Dart to infer the type from the first value (called type inference). The variable then gets a real type, such as `int`.
**Q2:** What type of language is Dart?
**A2:** Statically typed (types fixed and checked before running), null safe, object-oriented, and compiled (fast native code for release, hot reload in development). Python is dynamically typed by comparison. Cross-stack: Kotlin (`val`/`var`) and Swift (`let`/`var`) also infer types; JavaScript and Python do not check types before running.

### 2026-11-22 | Month 1, Week 1, Day 1, Chunk 1 (variables and types)
**Q:** Is `var` like Python variables, where the type can change?
**A:** No. `var` lets Dart infer the type from the first value, then the type is locked (`var x = 10; x = "hi";` is an error). Only `dynamic` allows changing type, and it should be used rarely because it removes Dart's type safety. Student's Python comparison was right in spirit but the word was `eval` (a different thing); the idea is Python's dynamic typing.

### 2026-11-22 | Month 1, Week 1, Day 1, Chunk 1 (variables and types)
**Q:** Are the types (`int`, `String`, `double`, `bool`) classified into groups?
**A:** Yes, by kind of data: numbers (`int`, `double`, `num`), text (`String`), yes/no (`bool`), collections (`List`, `Set`, `Map`, taught later in Week 1). Under the hood all are classes (parked: classes in Week 2). Student also confirmed: `bool` holds only `true` or `false`.

### 2026-11-22 | Month 1, Week 1, Day 1, Chunk 1 (variables and types)
**Q:** Student's own code gave an error: `bool passExam = true ?? "Passed" : "Failed";`
**A:** Two mistakes. (1) `??` (null fallback) was mixed with the ternary `? :`, which is not valid Dart. (2) A `bool` can only hold `true` or `false`, never text. Fix: `bool passExam = true;` and a separate `String result = "Passed";`. Ternary `condition ? a : b` is **parked for later**: Week 1, Day 2 (operators).

### 2026-11-22 | Month 1, Week 1, Day 1, Chunk 1 (variables and types)
**Q:** Why is `String` capital but `int`, `double`, `bool` lowercase?
**A:** Dart's normal rule is that type names are capitalised (`String`, `List`, `Map`, `Set`). `int`, `double`, `bool`, `num` are lowercase exceptions, kept lowercase so they feel familiar to developers from Java, C and Kotlin. Also: these are types, while `123` and `"hi"` are literals.

### 2026-11-22 | Month 1, Week 1, Day 1, Chunk 1 (variables and types)
**Q:** Can a String variable hold numbers and other symbols, like `String a = "1?>} @"`?
**A:** Yes. A String is text, and text can hold any characters: letters, digits, spaces, symbols. Quotes tell Dart "this is text". Note: the type is `String` with a capital S (`string` is an error). `"123"` is text, `123` is an int.

### 2026-11-25 | Month 1, Week 1, Day 3, Chunk 6 (Dart 3 switch expression)
**Q:** Why must a switch cover every possible value? Is that why a default is given?
**A:** Yes, the student's link is right. A switch expression must always produce a value, so Dart makes sure no input can be left without a matching case. `_` (default) is the catch-all that covers "everything else". The default is the tool, "cover every value" is the rule. A `bool` has only two values, so `true` and `false` cases already cover it. An `int` has endless values, so it needs `_`.
**Follow-up check:** student correctly said a bool switch with only `true` does not compile, because `false` has no result. Rule (cover every value) understood; `_` is one way to do it.

## Flutter widgets and UI

## State management

## Mobile engineering (cross-stack)

## Interviews and machine tests

## Tools and setup


## Dart: collections (List)

### 2026-12-01 | Month 1, Week 1, Day 5, Chunk 1 (creating a List, index, length)
**Q:** Can a List hold items like `[".", " ", "?", "787.9"]`?
**A:** Yes. A `List<String>` holds any text in quotes: letters, spaces, symbols, digits. `"787.9"` is a String because of the quotes, not a number. Without quotes, `787.9` is a double and a `List<String>` rejects it at compile time. Same quotes rule as Day 1 (`"77.6"` is a String). Check asked: what `items[1]` is (a single space).

### 2026-12-01 | Month 1, Week 1, Day 5, Chunk 1 (parked for later: Day 5 Chunk 4)
**Q:** Are `where`, `map`, `fold` only for Strings?
**A:** No. They are List methods (Iterable methods), so they work on a List of any type: ints, Strings, bools, your own classes. A List<String> is only one case. Taught properly in Day 5, Chunk 4 (`map`, `where`, `fold` basics, `toList()`). Parked for later.
- Follow-up (2026-12-01, same doubt): student asked if `where`/`map`/`fold` are only for Lists. Answer: no, they belong to `Iterable`, so they also work on a `Set` (Day 6). For now, use them on Lists. Student asks "only X?" twice in a row: possible belief that each method is tied to one type.

### 2026-12-02 | Month 1, Week 1, Day 5, Chunk 4b (`where` vs `map`, result type)
**Q:** Can the result of `where` also be another type? (Student quoted the `map` line "the result can even be another type".)
**A:** No. `where` only filters: its function answers true/false per item, and the kept items are unchanged, so a `List<int>` stays `List<int>`. Only `map` changes each item into a new value, so the type can change (`List<int>` to `List<String>`). Analogy: `where` is a sieve, `map` is a converter. Check asked: result type of `where` on `List<String>` (List<String>) and `map((n) => n.length)` (List<int>).

### 2026-12-02 | Month 1, Week 1, Day 5, Chunk 4b (`where` given a non-bool function)
**Q:** What happens if `map` is replaced with `where` in `marks.map((m) => 'Mark $m').toList()`?
**A:** Compile-time error: the function inside `where` must return `bool` (keep or drop), but it returns a `String`. The reverse (`map` with `m >= 40`) compiles but gives `[false, true, true]` (a `List<bool>`), no filtering. Rule: `where` function returns bool, `map` function returns any new value. Check asked: say both rules in own words.

### 2026-12-02 | Month 1, Week 1, Day 5, Chunk 4 (`toList()`)
**Q:** Can `where` and `map` not return answers without `.toList()`?
**A:** They return an `Iterable`, not a List. `print` shows round brackets `(80, 42)`. You can loop over an Iterable with `for-in`, but `[0]` and `add` need a real List, so `.toList()` is needed for those. Check asked: is `.toList()` needed for `passed[0]` (yes, index works only on a List).

### 2026-12-02 | Month 1, Week 1, Day 5, Chunk 4c (`fold`, the first argument)
**Q:** In `prices.fold(0, (sum, p) => sum + p)`, what does the `0` represent? Student thought it was an index.
**A:** It is the start value of the running total (`sum` before the first item), not an index. Analogy: a cash box that starts with 0 rupees. `fold(10, ...)` would give 510. Its type also sets the result type (0 gives int, '' gives String). Student's earlier habit: `0` means first position in `marks[0]` and `i = 0`. Check asked: result of `fold(10, ...)` on [100, 150, 250] (510).

### 2026-12-02 | Month 1, Week 1, Day 5, Chunk 4c (`fold`, how the calculation runs)
**Q:** Student did not understand how the `fold` calculation is done (after the "start value" answer).
**A:** Re-explained as a `for-in` loop with a `sum` variable that starts at 0 and gets `sum = sum + p` each round (100, 250, 500). `fold` is the same loop in one line: first argument = start of the box, the callback after `=>` is the `sum = sum + p` line, and its result becomes the next round's `sum`. Check asked: same loop with start 10, values after each round (110, 260, 510).

### 2026-12-02 | Month 1, Week 1, Day 5, Chunk 4 (what "Iterable" means)
**Q:** What do you mean by "Iterable ()"? Student thought it was regular brackets.
**A:** Iterable is a type name, like List, not a bracket. The round brackets are only how `print` shows an Iterable (`(80, 42)`); a List prints with square brackets. Analogy: List = shelf with numbered slots, Iterable = conveyor belt you can watch item by item but not index. `.toList()` moves items onto the shelf. Check asked: type of `(80, 42)` (Iterable) and what to add for square brackets (`.toList()`).

## Dart: collections (Set)

### 2026-12-03 | Month 1, Week 1, Day 6, Chunk 1 (`add` and `contains` on Set vs List)
**Q:** The teacher said `add` and `contains` work the same way on a Set as on a List. But a List really adds a number that is already inside, while a Set silently drops it. Why was it said that?
**A:** The student is right, and the wording was loose. The method names and the way you call them are the same (`x.add(5)`, `x.contains(5)`), but the rule behind them differs. A List keeps every item, duplicates included. A Set keeps each value only once, so adding a value it already holds changes nothing (`add` returns `false`, no error). `contains` gives the same true/false answer on both. Analogy: a List is a notebook where you can write the same name twice; a Set is a guest register that ignores a name already written.

## Dart: OOP (classes and objects)

### 2026-12-04 | Month 1, Week 2, Day 8, Chunk 2 (methods)
**Q:** How many chunks are there in Day 8?
**A:** Four, per `syllabus.md`: 1) class, fields, creating an object (done); 2) methods (now); 3) `this`; 4) getters and setters, private fields `_`. After all four: the student says understood, then exercises and interview questions. Constructors come next, on Day 9.

### 2026-12-05 | Month 1, Week 2, Day 8, Chunk 3 (`this`)
**Q:** In `rename(String name) { name = name; }`, what is wrong with `name = name`? It looks logically right, so why do we need `this`?
**A:** It feels right because a person reads the left `name` as "the field" and the right `name` as "the parameter". Dart does not guess by meaning. When two things have the same name, Dart uses the nearest one, and inside the method that is the parameter. So both sides are the parameter: it copies itself into itself, and the field stays `''`. `this.name` means "the field of this object", so `this.name = name` copies the parameter into the field. Another fix is to give the parameter a different name (`newName`), and then `this` is not needed. Analogy: two people called Ravi. At home, "Ravi" means your brother. To mean the neighbour, you say "neighbour Ravi".

### 2026-12-05 | Month 1, Week 2, Day 8, Chunk 4b (getter; setter is 4c)
**Q:** Is using the Wallet's `_balance` from another file called a getter, and using it in the same file (main and class together) called a setter?
**A:** No. The file decides only WHO may touch `_balance` directly: `_` makes it private to its file. Getter and setter are not about files. They are two special members you write inside the class: a getter (`int get balance => _balance;`) lets code READ the value, and a setter (`set balance(int v) => _balance = v;`, taught in 4c) lets code WRITE it. Both work the same in any file. In the same file, `w._balance` touches the field directly (no getter, no setter); `w.balance` calls the getter. Analogy: the locked room with the cash is `_balance`; the display window that shows the amount is the getter; the deposit counter that takes the money is the setter.

### 2026-12-05 | Month 1, Week 2, Day 8, Chunk 4b (why `_` if a getter lets other files read it)
**Q:** If a getter lets another file read the value, what is the use of `_`? Isn't private meant to keep the value inside the file?
**A:** Private does not mean "secret". It means "nobody outside can touch the field directly, so the class decides what is allowed". With `_balance` plus only a getter, other files can READ the balance but cannot CHANGE it (`w.balance = -500` and `w._balance = -500` are both compile errors). Changes go only through the class's own methods, like `deposit`, which can refuse bad values. If the class does not want others to even read it, it simply writes no getter. Analogy: a bank display screen shows your balance, but you cannot reach through the glass and change the number.

### 2026-12-05 | Month 1, Week 2, Day 8, Exercise 3 (`this`, second doubt)
**Q:** In Exercise 3 I did not know what to do until told to use `this`. Without `this`, `name = name; city = city;` prints only ` from ` two times. I still do not grasp the concept of `this`.
**A:** `this` = the object before the dot when the method is called. `e.update('Ann', 'Kochi')` means that inside `update`, `this` is `e`, so `this.name = name;` is exactly `e.name = 'Ann';`, the same line the student already writes in main. A plain `name` with no object in front means only the parameter, so `name = name` copies 'Ann' onto itself and the field stays `''`, which is why the print showed ` from ` twice. (First Q&A answer, the "two Ravis" analogy, did not land; this "object before the dot" version replaced it.)
**Result:** Check answered correctly first try: "this means p, it sets p.city to Pune". The "object before the dot" explanation worked.

### 2026-12-05 | Month 1, Week 2, Day 9, Chunk 2 (named parameters in constructors: does position matter?)
**Q:** Do named parameters give importance to position?
**A:** No. Named parameters (inside `{ }`) are matched by their label, not by their place, so `Product(title: 'Pen', price: 20.0)` and `Product(price: 20.0, title: 'Pen')` are the same. Positional parameters (Chunk 1b, `User(this.name, this.age);`) are matched by seat order, so `User(30, 'Asha')` is a compile error (30 lands in the `String name` seat). Analogy: bus seats (positional) vs a labelled form (named). Same rule as Day 4 functions, because a constructor is a special function.
**Note:** Repeat doubt. The same question was asked on 2026-11-26 (Day 4, Chunk 3, functions). The student did not carry the Day 4 rule over to constructors on their own.
