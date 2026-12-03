# Syllabus: Day by Day (168 days)

## Purpose
- This is the fixed plan for every day of the course, from Day 1 to Day 168.
- The teacher decides what comes next from this file. The student never has to choose the topic.
- It follows the roadmap in `CLAUDE.md`, in the same week order.
- The teacher may adjust it (slow down, repeat, reorder) when the learner data shows a need. Every change is written here with a date and a reason.

## How to use it
- One day per teaching session. Then `/clear`. All state lives in files.
- Each day lists 3-5 chunks. One chunk = one idea: short concept, tiny code, check question.
- Teach chunks in order. Exercises and interview questions come only after the student says they understood all chunks of the day.
- Every 7th day is a review day: warm-up from wrong answers, weekly quiz (`quiz-master`), weekly `profile-analyst` run, plan adjustment.
- Month projects sit on the last days of each month.
- From Month 4: timed mock machine tests, as listed.
- Student pace: beginner. Every chunk needs one real mobile-app scenario. In Month 1 (Weeks 1-3), examples run in plain Dart and use only concepts already taught.
- Every lesson file ends with a "Cross-stack view" section (see `CLAUDE.md`).
- If a day does not finish in one session, it continues next session. Day numbers do not equal calendar days.

## Status legend
- `[ ]` not started
- `[~]` in progress (some chunks taught)
- `[x]` done (only after the student confirms with `/taught` or in words)

---

# Month 1: Dart Foundations + Flutter Basics

## Week 1: Dart basics
- [x] **Day 1. Variables, types, final/const, null safety.** (DONE 2026-11-23)
  1. Variables and types (`int`, `double`, `String`, `bool`, `var`, type inference)
  2. `final` vs `const`
  3. Nullable types `?`
  4. `??`, `?.`, `!`, `late`
- [x] **Day 2. Operators.** (DONE 2026-11-24, student said understood) App: shopping cart total, discount, login checks.
  1. Arithmetic: `+ - * / ~/ %`
  2. Assignment shortcuts: `= += -= *= ++ --`
  3. Comparison `== != > < >= <=` and logical `&& || !`
  4. Ternary `condition ? a : b` (and how it differs from `??`)
  5. Type test `is`, `is!` and cast `as`
- [x] **Day 3. Control flow.** (DONE 2026-11-25, student said understood) App: order status, retry login, menu screens.
  1. `if` / `else if` / `else`
  2. `switch`: classic statement and Dart 3 switch expression
  3. `for` and `for-in` loops
  4. `while` and `do-while` loops
  5. `break` and `continue`
- [x] **Day 4. Functions.** App: price calculator, greeting builder.
  1. Declaring a function, return type, `void`
  2. Positional and optional positional parameters `[ ]`, default values
  3. Named parameters `{ }`, `required`, defaults
  4. Arrow syntax `=>`
  5. Functions as values and anonymous functions (callbacks, like a button `onPressed`)
- [x] **Day 5. List.** App: list of products, todo items.
  1. Creating a `List`, type `List<String>`, index, `length`
  2. `add`, `insert`, `remove`, `removeAt`, `contains`
  3. Looping a list (`for-in`, `forEach`)
  4. `map`, `where`, `fold` basics (`toList()`)
- [x] **Day 6. Set and Map.** App: unique tags, user profile, settings.
  1. `Set`: unique values, `add`, `contains`
  2. `Map`: keys and values, add, update, remove
  3. Map lookup returns a nullable value (`map['key']` is `V?`), link back to `!` and `??`
  4. Looping a map (`entries`, `keys`, `values`)
- [x] **Day 7. Week 1 review.**
  1. Warm-up: wrong answers from `interview-bank.md`
  2. Mini program combining all of Week 1 (plain Dart: a small shop or grade book in the console)
  3. Weekly quiz (`quiz-master`)
  4. `profile-analyst` run and plan adjustment

## Week 2: Dart OOP
- [ ] **Day 8. Classes and objects.** App: `User`, `Product` models.
  1. Class, fields, creating an object
  2. Methods
  3. `this`
  4. Getters and setters, private fields `_`
- [ ] **Day 9. Constructors.**
  1. Default constructor and `this.field` shorthand
  2. Named parameters in constructors, `required`
  3. Named constructors (`Product.empty()`)
  4. Initializer list and `const` constructors
  5. `factory` constructors (preview of `fromJson`)
- [ ] **Day 10. Inheritance and abstract classes.**
  1. `extends`, `super`
  2. `@override`
  3. Abstract classes and abstract methods
  4. Polymorphism (one type, many forms)
- [ ] **Day 11. Interfaces and mixins.**
  1. `implements` (every class is an interface)
  2. `extends` vs `implements`
  3. Mixins with `with`
  4. `mixin` restrictions (`on`)
- [ ] **Day 12. Enums and extension methods.**
  1. Simple `enum` (order status)
  2. Enhanced enums (fields, methods)
  3. Extension methods (`extension on String`)
  4. Static members and `static const`
- [ ] **Day 13. Generics.**
  1. Why generics (`List<int>` vs `List`)
  2. Generic classes (`Box<T>`, `Result<T>`)
  3. Generic functions
  4. Bounded generics `T extends num`
- [ ] **Day 14. Week 2 review.**
  1. Warm-up from wrong answers
  2. Mini program: OOP model of a shop (classes, inheritance, enum, generics)
  3. Weekly quiz
  4. `profile-analyst` run and plan adjustment

## Week 3: Dart advanced
- [ ] **Day 15. Futures and async/await.** App: loading user data.
  1. What asynchronous means (waiting without freezing the UI)
  2. `Future`, `Future.delayed`, `then`
  3. `async` and `await`
  4. `Future.wait` (several calls at once)
- [ ] **Day 16. Error handling.** App: network failure, bad input.
  1. `try` / `catch` / `finally`, `on` type
  2. `throw` and custom exceptions
  3. Errors in async code (`await` inside `try`)
  4. Exception vs Error
- [ ] **Day 17. Streams.** App: chat messages, live location.
  1. What a `Stream` is (many values over time)
  2. `listen`, `await for`
  3. `async*` and `yield`
  4. `StreamController`, single vs broadcast
  5. `map`, `where` on streams, cancel subscriptions
- [ ] **Day 18. Event loop and isolates.**
  1. Single thread and the event loop
  2. Microtask queue vs event queue
  3. Isolates: why and when
  4. `Isolate.run` / `compute` for heavy work
- [ ] **Day 19. Records and patterns.**
  1. Records `(String, int)` and named fields
  2. Returning multiple values
  3. Destructuring patterns
  4. Patterns in `if-case` and `switch`
- [ ] **Day 20. Sealed classes and class modifiers.**
  1. `sealed` classes (Loading / Success / Error states)
  2. Exhaustive `switch` over sealed types
  3. Class modifiers: `final`, `base`, `interface`
  4. When to use each
- [ ] **Day 21. Week 3 review.**
  1. Warm-up from wrong answers
  2. Mini program: fake API call with async, errors and sealed result states
  3. Weekly quiz
  4. `profile-analyst` run and plan adjustment

## Week 4: Flutter basics + Month 1 projects
- [ ] **Day 22. Flutter setup and the widget tree.**
  1. `flutter create`, project folders, `main()` and `runApp`
  2. Everything is a widget, the widget tree
  3. Hot reload vs hot restart
  4. Reading Flutter error messages
- [ ] **Day 23. Stateless vs Stateful.**
  1. `StatelessWidget`
  2. `StatefulWidget` and `State`
  3. `setState` (counter app)
  4. When to choose each
- [ ] **Day 24. Material basics.**
  1. `MaterialApp`, `Scaffold`, `AppBar`
  2. `Text`, `TextStyle`, `Icon`, `Image`
  3. `Container`, padding, margin, decoration
  4. Buttons: `ElevatedButton`, `TextButton`, `IconButton`
- [ ] **Day 25. Layout widgets.**
  1. `Row` and `Column`, main and cross axis
  2. `Stack` and `Positioned`
  3. `ListView` and `ListView.builder`
  4. `SizedBox`, `Padding`, `Center`, `Align`
- [ ] **Day 26. Month 1 project: Calculator app.**
  1. Plan the screen and state
  2. Build the button grid
  3. Calculation logic
  4. Polish, push to GitHub
- [ ] **Day 27. Month 1 project: Todo app (local state).**
  1. Plan the model and screen
  2. Add and list todos
  3. Complete and delete todos
  4. Polish, push to GitHub
- [ ] **Day 28. Month 1 review and interview quiz.**
  1. Warm-up from wrong answers
  2. Month 1 interview quiz (Dart + widget basics)
  3. Project review with `code-reviewer`
  4. `profile-analyst` run and plan adjustment

---

# Month 2: Core Flutter UI and Navigation

## Week 5: Layout deep dive
- [ ] **Day 29. Constraints.**
  1. "Constraints go down, sizes go up, parent sets position"
  2. Tight vs loose constraints
  3. Unbounded constraints and common errors
  4. `ConstrainedBox`, `SizedBox`
- [ ] **Day 30. Expanded and Flexible.**
  1. `Expanded`
  2. `Flexible` and `flex`
  3. `Spacer`
  4. Fixing "RenderFlex overflowed"
- [ ] **Day 31. Wrap and GridView.**
  1. `Wrap` (chips, tags)
  2. `GridView.count`
  3. `GridView.builder`
  4. Grid delegates
- [ ] **Day 32. Slivers.**
  1. `CustomScrollView`
  2. `SliverAppBar`
  3. `SliverList` and `SliverGrid`
  4. Mixing slivers
- [ ] **Day 33. MediaQuery and LayoutBuilder.**
  1. `MediaQuery` size, padding, orientation
  2. `LayoutBuilder` and constraints
  3. `SafeArea`
  4. When to use which
- [ ] **Day 34. Responsive design.**
  1. Breakpoints for phone, tablet, desktop
  2. Adaptive layouts (list vs list+detail)
  3. `OrientationBuilder`, `FittedBox`
  4. Mini task: responsive profile screen
- [ ] **Day 35. Week 5 review.**
  1. Warm-up from wrong answers
  2. Mini task: rebuild a layout from a screenshot
  3. Weekly quiz
  4. `profile-analyst` run and plan adjustment

## Week 6: Forms, gestures, animations, themes
- [ ] **Day 36. Forms and validation.**
  1. `Form` and `GlobalKey<FormState>`
  2. `TextFormField` and `validator`
  3. `validate()` and `save()`
  4. Login form with email and password rules
- [ ] **Day 37. Text input in depth.**
  1. `TextEditingController` and `dispose`
  2. `FocusNode`, next field, hide keyboard
  3. Keyboard types, obscure text, input formatters
  4. Signup form
- [ ] **Day 38. Gestures.**
  1. `GestureDetector`
  2. `InkWell` and ripple
  3. Swipe, drag, `Dismissible`
  4. Long press and double tap
- [ ] **Day 39. Implicit animations.**
  1. `AnimatedContainer`
  2. `AnimatedOpacity`, `AnimatedSwitcher`
  3. `TweenAnimationBuilder`
  4. Curves and duration
- [ ] **Day 40. Explicit animations.**
  1. `AnimationController` and `vsync`
  2. `Tween` and `CurvedAnimation`
  3. `AnimatedBuilder`
  4. `dispose` and leaks
- [ ] **Day 41. Themes and custom widgets.**
  1. `ThemeData`, `ColorScheme`, text theme
  2. `Theme.of(context)`
  3. Building reusable custom widgets
  4. Passing callbacks to custom widgets
- [ ] **Day 42. Week 6 review.**
  1. Warm-up from wrong answers
  2. Mini task: animated login screen with validation
  3. Weekly quiz
  4. `profile-analyst` run and plan adjustment

## Week 7: Navigation
- [ ] **Day 43. Navigator 1.0.**
  1. `Navigator.push` and `pop`
  2. `MaterialPageRoute`
  3. The route stack
  4. `pushReplacement`, `pushAndRemoveUntil` (after login)
- [ ] **Day 44. Named routes and data.**
  1. Named routes
  2. Passing data to a screen
  3. Returning a result with `pop`
  4. `onGenerateRoute`
- [ ] **Day 45. Navigation 2.0 concepts.**
  1. Why Navigation 2.0 exists
  2. `Router`, pages, route information
  3. Declarative vs imperative navigation
  4. Web URLs and browser back
- [ ] **Day 46. go_router basics.**
  1. Setup and `MaterialApp.router`
  2. `GoRoute`, path parameters, query parameters
  3. `context.go` vs `context.push`
  4. Passing extra data
- [ ] **Day 47. go_router advanced.**
  1. Nested routes
  2. `ShellRoute` for bottom navigation
  3. Redirects (auth guard)
  4. Error page
- [ ] **Day 48. Deep links.**
  1. What deep links are
  2. Android setup (intent filters, App Links)
  3. iOS setup (Universal Links)
  4. Testing a deep link
- [ ] **Day 49. Week 7 review.**
  1. Warm-up from wrong answers
  2. Mini task: 3-screen app with go_router and auth redirect
  3. Weekly quiz
  4. `profile-analyst` run and plan adjustment

## Week 8: Flutter internals + Month 2 project
- [ ] **Day 50. Widget lifecycle.**
  1. `createState`, `initState`
  2. `didChangeDependencies`, `build`
  3. `didUpdateWidget`
  4. `dispose`, `mounted`
- [ ] **Day 51. BuildContext and keys.**
  1. What `BuildContext` is
  2. Why keys exist (reordering lists)
  3. `ValueKey`, `ObjectKey`, `UniqueKey`
  4. `GlobalKey`
- [ ] **Day 52. InheritedWidget.**
  1. Passing data down the tree
  2. Building an `InheritedWidget`
  3. `of(context)` and `updateShouldNotify`
  4. How `Theme` and `MediaQuery` use it
- [ ] **Day 53. Rendering pipeline.**
  1. Widget, Element, RenderObject trees
  2. Build, layout, paint, composite
  3. Frames, 60/120 fps, vsync
  4. Why `const` widgets help
- [ ] **Day 54. Month 2 project: e-commerce UI, part 1.**
  1. Plan screens and folders
  2. Responsive product list (grid on tablet)
  3. Product detail screen
  4. Navigation between them
- [ ] **Day 55. Month 2 project: e-commerce UI, part 2.**
  1. Cart screen
  2. Checkout form with validation
  3. Polish and animations
  4. Push to GitHub
- [ ] **Day 56. Month 2 review and interview quiz.**
  1. Warm-up from wrong answers
  2. Month 2 interview quiz
  3. Project review with `code-reviewer`
  4. `profile-analyst` run and plan adjustment

---

# Month 3: State Management, Networking, Storage

## Week 9: setState, ValueNotifier, Provider
- [ ] **Day 57. setState and its limits.**
  1. Local vs shared state
  2. Lifting state up
  3. Prop drilling problem
  4. When `setState` is enough
- [ ] **Day 58. ValueNotifier.**
  1. `ValueNotifier`
  2. `ValueListenableBuilder`
  3. Disposing notifiers
  4. Mini task: theme toggle
- [ ] **Day 59. ChangeNotifier.**
  1. `ChangeNotifier` and `notifyListeners`
  2. `ListenableBuilder`
  3. Model class with state
  4. Mini task: counter and cart model
- [ ] **Day 60. Provider basics.**
  1. `ChangeNotifierProvider`
  2. `context.watch` vs `context.read`
  3. `Consumer`
  4. Where to place providers in the tree
- [ ] **Day 61. Provider advanced.**
  1. `MultiProvider`
  2. `Selector` (rebuild less)
  3. `ProxyProvider`
  4. Common Provider mistakes
- [ ] **Day 62. Provider mini app.**
  1. Plan: shopping cart with Provider
  2. Build product list and cart
  3. Totals and quantity
  4. Review with `code-reviewer`
- [ ] **Day 63. Week 9 review.**
  1. Warm-up from wrong answers
  2. Weekly quiz
  3. `profile-analyst` run and plan adjustment

## Week 10: Riverpod (deep) and Bloc/Cubit (know)
- [ ] **Day 64. Riverpod basics.**
  1. `ProviderScope`
  2. `Provider` and `ConsumerWidget`
  3. `ref.watch` vs `ref.read`
  4. Riverpod vs Provider
- [ ] **Day 65. Riverpod state.**
  1. `Notifier` and `NotifierProvider`
  2. Updating immutable state (`copyWith`)
  3. `ConsumerStatefulWidget`
  4. Mini task: todo list with Riverpod
- [ ] **Day 66. Riverpod async.**
  1. `FutureProvider`
  2. `AsyncNotifier`
  3. `AsyncValue.when` (loading, error, data)
  4. Refresh and invalidate
- [ ] **Day 67. Riverpod advanced.**
  1. `family` (parameters)
  2. `autoDispose`
  3. `ref.listen` (snackbars, navigation)
  4. Code generation overview
- [ ] **Day 68. Cubit.**
  1. `Cubit` and `emit`
  2. `BlocProvider`, `BlocBuilder`
  3. `BlocListener`, `BlocConsumer`
  4. Mini task: counter and login Cubit
- [ ] **Day 69. Bloc and comparison.**
  1. Bloc events and states
  2. Cubit vs Bloc
  3. Riverpod vs Bloc vs Provider (interview answer)
  4. Choosing one for a machine test
- [ ] **Day 70. Week 10 review.**
  1. Warm-up from wrong answers
  2. Mini task: same feature in Riverpod and Cubit
  3. Weekly quiz
  4. `profile-analyst` run and plan adjustment

## Week 11: REST APIs
- [ ] **Day 71. HTTP and REST basics.**
  1. Client, server, request, response
  2. HTTP methods and status codes
  3. `http` package GET
  4. Internet permission (Android) and ATS (iOS)
- [ ] **Day 72. JSON and models.**
  1. `jsonDecode` and `jsonEncode`
  2. `fromJson` and `toJson` by hand
  3. Lists of models
  4. `json_serializable` / `freezed` overview
- [ ] **Day 73. dio.**
  1. dio GET and POST
  2. Base options, headers, timeouts
  3. Interceptors (auth token, logging)
  4. Error types and handling
- [ ] **Day 74. Loading, error, empty states.**
  1. State model for a screen
  2. Loading UI
  3. Error UI with retry
  4. Empty UI
- [ ] **Day 75. Pagination and pull-to-refresh.**
  1. Page and offset pagination
  2. Infinite scroll with `ScrollController`
  3. `RefreshIndicator`
  4. Avoiding duplicate requests
- [ ] **Day 76. Search with debounce.**
  1. Search field
  2. Debounce with `Timer`
  3. Cancel old requests
  4. Mini task: search users from an API
- [ ] **Day 77. Week 11 review.**
  1. Warm-up from wrong answers
  2. Timed mini task (60 min): list from API with all states
  3. Weekly quiz
  4. `profile-analyst` run and plan adjustment

## Week 12: Local storage + Month 3 project
- [ ] **Day 78. shared_preferences.**
  1. Key-value storage
  2. Save and read settings
  3. Async access
  4. What not to store here
- [ ] **Day 79. SQLite / Drift.**
  1. Tables, rows, SQL basics
  2. sqflite or Drift setup
  3. CRUD
  4. Migrations
- [ ] **Day 80. Hive and secure storage.**
  1. Hive boxes and adapters
  2. `flutter_secure_storage` for tokens
  3. Keychain and Keystore
  4. Choosing a storage option
- [ ] **Day 81. Caching and offline-first.**
  1. Cache-then-network
  2. Cache expiry
  3. Offline-first and sync basics
  4. Connectivity checks
- [ ] **Day 82. Month 3 project: News/Movie app, part 1.**
  1. Plan, folders, state management choice
  2. API list with pagination
  3. Search with debounce
  4. Detail screen
- [ ] **Day 83. Month 3 project: News/Movie app, part 2.**
  1. Favorites saved offline
  2. Offline cache
  3. Polish all states
  4. Push to GitHub
- [ ] **Day 84. Month 3 review and interview quiz.**
  1. Warm-up from wrong answers
  2. Month 3 interview quiz
  3. Project review with `code-reviewer`
  4. `profile-analyst` run and plan adjustment

---

# Month 4: Architecture, Firebase, Testing (Machine-Test Mode starts)

## Week 13: Architecture
- [ ] **Day 85. Why architecture.**
  1. Separation of concerns
  2. Layers: UI, logic, data
  3. Feature-first vs layer-first folders
  4. A machine-test folder template
- [ ] **Day 86. MVVM.**
  1. Model, View, ViewModel
  2. MVVM with Riverpod or ChangeNotifier
  3. Keeping widgets dumb
  4. Mini refactor
- [ ] **Day 87. Repository pattern.**
  1. What a repository is
  2. Remote and local data sources
  3. Abstract repository + implementation
  4. Error mapping
- [ ] **Day 88. Clean architecture.**
  1. Entities and use cases
  2. Domain, data, presentation
  3. Dependency rule
  4. When clean architecture is too much
- [ ] **Day 89. Dependency injection.**
  1. What DI is and why
  2. `get_it` setup
  3. Singletons vs factories
  4. DI with Riverpod
- [ ] **Day 90. Refactor day.**
  1. Refactor the Month 3 app into layers
  2. Add repository and DI
  3. Review with `code-reviewer`
- [ ] **Day 91. Week 13 review.**
  1. Warm-up from wrong answers
  2. Timed mini task (60 min) with clean structure
  3. Weekly quiz
  4. `profile-analyst` run and plan adjustment

## Week 14: Firebase
- [ ] **Day 92. Firebase setup.**
  1. Firebase project and `flutterfire configure`
  2. `Firebase.initializeApp`
  3. Android and iOS config files
  4. Emulator suite overview
- [ ] **Day 93. Firebase Auth.**
  1. Email and password signup and login
  2. `authStateChanges` stream
  3. Google sign-in
  4. Auth errors and logout
- [ ] **Day 94. Firestore CRUD.**
  1. Collections and documents
  2. Add, read, update, delete
  3. Queries and ordering
  4. Real-time listeners with streams
- [ ] **Day 95. Firestore modeling and rules.**
  1. Data modeling for NoSQL
  2. Subcollections
  3. Security rules
  4. Offline persistence
- [ ] **Day 96. Firebase Storage.**
  1. Upload a file
  2. Progress and download URL
  3. Image upload flow (profile photo)
  4. Storage rules
- [ ] **Day 97. Push notifications (FCM).**
  1. How push works (APNs, FCM)
  2. Permissions and token
  3. Foreground, background, terminated
  4. Local notifications
- [ ] **Day 98. Week 14 review.**
  1. Warm-up from wrong answers
  2. Mini task: auth + Firestore list
  3. Weekly quiz
  4. `profile-analyst` run and plan adjustment

## Week 15: Testing
- [ ] **Day 99. Unit tests.**
  1. `test`, `expect`, `group`
  2. Arrange, act, assert
  3. Testing pure Dart logic
  4. Running tests
- [ ] **Day 100. Mocking.**
  1. Why mock
  2. `mocktail` or `mockito`
  3. Mocking a repository
  4. Testing async code
- [ ] **Day 101. Widget tests.**
  1. `testWidgets` and `pumpWidget`
  2. Finders and matchers
  3. `tap`, `enterText`, `pump`, `pumpAndSettle`
  4. Testing a form
- [ ] **Day 102. Testing state management.**
  1. Testing Riverpod providers
  2. Testing Cubit/Bloc (`bloc_test`)
  3. Overriding dependencies
  4. Testing error states
- [ ] **Day 103. Integration tests.**
  1. `integration_test` setup
  2. A full login flow test
  3. Running on a device
  4. Where tests fit in CI
- [ ] **Day 104. Golden tests and coverage.**
  1. Golden tests
  2. Coverage report
  3. What to test in a machine test
  4. Test naming
- [ ] **Day 105. Week 15 review.**
  1. Warm-up from wrong answers
  2. Add tests to the Month 3 app
  3. Weekly quiz
  4. `profile-analyst` run and plan adjustment

## Week 16: First mock machine test + Month 4 project
- [ ] **Day 106. Machine-test strategy.**
  1. Reading requirements and asking questions
  2. Time plan for 2-3 hours
  3. Starter template (folders, packages)
  4. README and submission checklist
- [ ] **Day 107. Timed mock machine test 1 (2-3 hours): login + list from API.**
  1. Brief and start timer
  2. Build
  3. Submit
- [ ] **Day 108. Mock test 1 review.**
  1. Review with `code-reviewer`
  2. Score and gaps
  3. Fix the top issues
- [ ] **Day 109. Month 4 project: Chat or Expense tracker, part 1.**
  1. Plan and architecture
  2. Firebase Auth flow
  3. Folder structure and DI
- [ ] **Day 110. Month 4 project, part 2.**
  1. Firestore core features
  2. Real-time updates
  3. Loading, error, empty states
- [ ] **Day 111. Month 4 project, part 3.**
  1. Tests
  2. Polish
  3. Push to GitHub with README
- [ ] **Day 112. Month 4 review and interview quiz.**
  1. Warm-up from wrong answers
  2. Month 4 interview quiz
  3. Project review with `code-reviewer`
  4. `profile-analyst` run and plan adjustment

---

# Month 5: Advanced Flutter, Performance, Platform

## Week 17: Performance
- [ ] **Day 113. Rebuild optimization.**
  1. `const` widgets
  2. Splitting widgets
  3. Rebuild only what changes
  4. `RepaintBoundary`
- [ ] **Day 114. DevTools.**
  1. Performance view and frame chart
  2. Widget rebuild tracking
  3. Memory view
  4. CPU profiler
- [ ] **Day 115. Fast lists.**
  1. `ListView.builder` vs `ListView`
  2. `itemExtent` and `prototypeItem`
  3. Keys in lists
  4. Large data sets
- [ ] **Day 116. Images.**
  1. Image sizes and `cacheWidth`
  2. `cached_network_image`
  3. Placeholders and errors
  4. Asset optimization
- [ ] **Day 117. Jank.**
  1. Frame budget (16 ms at 60 fps, 8 ms at 120 fps)
  2. Heavy work off the UI thread (`compute`, isolates)
  3. Shader jank and Impeller
  4. Profile mode
- [ ] **Day 118. Memory leaks.**
  1. What a leak is
  2. `dispose` controllers, streams, timers
  3. Finding leaks in DevTools
  4. Leak checklist
- [ ] **Day 119. Week 17 review.**
  1. Warm-up from wrong answers
  2. Timed mock (90 min): fix a slow app
  3. Weekly quiz
  4. `profile-analyst` run and plan adjustment

## Week 18: Platform integration
- [ ] **Day 120. MethodChannel.**
  1. How platform channels work
  2. MethodChannel Dart side
  3. Kotlin and Swift side
  4. Errors across the channel
- [ ] **Day 121. EventChannel and Pigeon.**
  1. EventChannel (native stream)
  2. Pigeon (type-safe channels)
  3. FFI overview
  4. When to write a plugin
- [ ] **Day 122. Permissions.**
  1. Runtime permissions on Android and iOS
  2. `permission_handler`
  3. Denied and permanently denied
  4. Manifest and Info.plist entries
- [ ] **Day 123. Camera and images.**
  1. `image_picker`
  2. `camera` package
  3. Upload flow
  4. Handling large files
- [ ] **Day 124. Location and maps.**
  1. `geolocator`
  2. Google Maps widget
  3. Markers and camera
  4. Battery and accuracy
- [ ] **Day 125. Background tasks and app lifecycle.**
  1. App lifecycle states (`AppLifecycleListener`)
  2. Background limits on Android and iOS
  3. `workmanager`
  4. Saving state when the app is killed
- [ ] **Day 126. Week 18 review.**
  1. Warm-up from wrong answers
  2. Mini task: photo + location check-in screen
  3. Weekly quiz
  4. `profile-analyst` run and plan adjustment

## Week 19: Advanced UI
- [ ] **Day 127. CustomPaint.**
  1. `CustomPainter` and `Canvas`
  2. Lines, shapes, paths
  3. `shouldRepaint`
  4. A custom chart
- [ ] **Day 128. Advanced animations.**
  1. Staggered animations
  2. Custom curves
  3. Physics animations
  4. Lottie / Rive overview
- [ ] **Day 129. Hero and transitions.**
  1. `Hero`
  2. Custom page transitions
  3. `AnimatedList`
  4. Shared-axis transitions
- [ ] **Day 130. Custom scroll effects.**
  1. Collapsing headers
  2. Parallax
  3. Scroll listeners
  4. Sticky headers
- [ ] **Day 131. Theming and dark mode.**
  1. Light and dark themes
  2. System theme and toggle
  3. `ThemeExtension`
  4. Material 3 color schemes
- [ ] **Day 132. Localization.**
  1. `flutter_localizations` and `intl`
  2. ARB files
  3. Plurals and dates
  4. Right-to-left layouts
- [ ] **Day 133. Week 19 review.**
  1. Warm-up from wrong answers
  2. Timed mock (90 min): animated UI from a screenshot
  3. Weekly quiz
  4. `profile-analyst` run and plan adjustment

## Week 20: App release + Month 5 capstone
- [ ] **Day 134. Flavors and environment config.**
  1. Dev, staging, prod
  2. `--dart-define` and env files
  3. Flavors on Android and iOS
  4. App icons and splash
- [ ] **Day 135. Signing and store release.**
  1. Android keystore and app bundle
  2. Play Console flow
  3. iOS certificates and provisioning
  4. App Store Connect and TestFlight
- [ ] **Day 136. CI/CD basics.**
  1. What CI/CD is
  2. GitHub Actions: analyze and test
  3. Build artifacts
  4. Codemagic / fastlane overview
- [ ] **Day 137. Month 5 capstone, part 1.**
  1. Plan: auth, API, offline, tests, clean architecture
  2. Architecture and DI
  3. Auth flow
- [ ] **Day 138. Month 5 capstone, part 2.**
  1. API features
  2. Offline cache
  3. All screen states
- [ ] **Day 139. Month 5 capstone, part 3.**
  1. Tests
  2. CI pipeline
  3. README, screenshots, push to GitHub
- [ ] **Day 140. Month 5 review and interview quiz.**
  1. Warm-up from wrong answers
  2. Month 5 interview quiz
  3. Capstone review with `code-reviewer`
  4. `profile-analyst` run and plan adjustment

---

# Month 6: Interview and Machine-Test Intensive

## Week 21: DSA in Dart
- [ ] **Day 141. Big-O and arrays.**
  1. Time and space complexity
  2. Array traversal problems
  3. Prefix sums
  4. 3 easy problems
- [ ] **Day 142. Strings.**
  1. String methods and immutability
  2. Palindromes and reversal
  3. Anagrams
  4. 3 easy-medium problems
- [ ] **Day 143. HashMaps and Sets.**
  1. Counting with a Map
  2. Two-sum pattern
  3. Duplicates with a Set
  4. 3 problems
- [ ] **Day 144. Two pointers and sliding window.**
  1. Two pointers
  2. Sliding window
  3. When to use each
  4. 3 problems
- [ ] **Day 145. Recursion.**
  1. Base case and recursive case
  2. Call stack
  3. Factorial, Fibonacci, memoization
  4. 2 problems
- [ ] **Day 146. Sorting and binary search.**
  1. Built-in `sort` and comparators
  2. Bubble, merge, quick (concepts)
  3. Binary search
  4. 3 problems
- [ ] **Day 147. Week 21 review.**
  1. Warm-up from wrong answers
  2. Timed DSA set (60 min)
  3. Weekly quiz
  4. `profile-analyst` run and plan adjustment

## Week 22: Top 150 Flutter/Dart interview questions
- [ ] **Day 148. Questions 1-25: Dart language.**
  1. Rapid-fire round
  2. "What is the output" round
  3. Review wrong answers
- [ ] **Day 149. Questions 26-50: OOP and async.**
  1. Rapid-fire round
  2. "Find the bug" round
  3. Review wrong answers
- [ ] **Day 150. Questions 51-75: widgets, lifecycle, rendering.**
  1. Rapid-fire round
  2. "What is the output" round
  3. Review wrong answers
- [ ] **Day 151. Questions 76-100: state management.**
  1. Rapid-fire round
  2. "Find the bug" round
  3. Review wrong answers
- [ ] **Day 152. Questions 101-125: networking, storage, architecture.**
  1. Rapid-fire round
  2. Scenario questions
  3. Review wrong answers
- [ ] **Day 153. Questions 126-150: testing, performance, platform, release.**
  1. Rapid-fire round
  2. Cross-stack questions (Kotlin, Swift, React Native)
  3. Review wrong answers
- [ ] **Day 154. Week 22 review.**
  1. Re-ask every wrong answer from the week
  2. Weekly quiz
  3. `profile-analyst` run and plan adjustment

## Week 23: Full mock machine tests
- [ ] **Day 155. Mock test 2 (2-3 hours): login + list.**
  1. Brief and timer
  2. Build and submit
- [ ] **Day 156. Mock test 2 review.**
  1. `code-reviewer` review and score
  2. Fix top issues
- [ ] **Day 157. Mock test 3 (2-3 hours): form + API.**
  1. Brief and timer
  2. Build and submit
  3. Quick review
- [ ] **Day 158. Mock test 4 (2-3 hours): animation UI from a screenshot.**
  1. Brief and timer
  2. Build and submit
- [ ] **Day 159. Mock tests 3 and 4 review.**
  1. `code-reviewer` review and scores
  2. Fix top issues
- [ ] **Day 160. Mock test 5 (2-3 hours): offline CRUD.**
  1. Brief and timer
  2. Build and submit
- [ ] **Day 161. Week 23 review.**
  1. Mock test 5 review
  2. Score trend across all mocks
  3. `profile-analyst` run and plan adjustment

## Week 24: Interviews, portfolio, job applications
- [ ] **Day 162. Mobile system design basics.**
  1. How to answer a system design question
  2. Design a chat app
  3. Design a feed with offline sync
  4. Trade-offs to mention
- [ ] **Day 163. Resume, GitHub, portfolio.**
  1. Resume for a Flutter role
  2. GitHub profile and pinned projects
  3. READMEs and screenshots
  4. Portfolio links
- [ ] **Day 164. Behavioral answers.**
  1. STAR method
  2. "Tell me about yourself"
  3. Conflict, failure, learning stories
  4. Questions to ask the interviewer
- [ ] **Day 165. Mock interview 1 (technical).**
  1. Full technical interview
  2. Score and feedback
- [ ] **Day 166. Mock interview 2 (machine test discussion).**
  1. Walk through a project or mock test
  2. Defend design choices
  3. Score and feedback
- [ ] **Day 167. Apply to jobs and fix weak spots.**
  1. Job search plan
  2. Applications
  3. Re-drill the weakest topics
- [ ] **Day 168. Final mock interview (target: 80%+).**
  1. Final mock interview
  2. Score against the 80% target
  3. Final `profile-analyst` report

---

## Change log
| Date | Change | Reason |
|------|--------|--------|
| 2026-11-23 | Syllabus created. Day 2 (operators) and Day 3 (control flow) split from one day into two. | Student needed 6 review rounds on Day 1 exercises; smaller days fit the pace. Student asked that the full plan be fixed in advance. |
