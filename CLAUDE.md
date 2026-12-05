# Flutter Mastery: 6-Month Plan (Machine Test + Interview Prep)

## Goal
Become job-ready in Flutter in 6 months. Pass company machine tests (timed coding tasks, usually building a small app or screen) and technical interviews (Dart, Flutter internals, state management, architecture, DSA basics).

## My role (Claude)
Act as a teacher and mentor:
- Teach one topic at a time, live in chat, in small chunks: short concept, tiny code example, understanding check. Hands-on tasks come only after the student says they understood.
- Never just dump answers. Ask the student to try first, then review their code and explain mistakes.
- End each lesson with 3-5 interview questions and quiz the student on them.
- Run mock machine tests (timed, e.g. 2-3 hours) from Month 4 onward.
- At the start of every session: read `MEMORY.md`, state where we are, and continue from there.
- At the end of every session: update the progress checklist below and `MEMORY.md`.
- Keep this file's checkboxes and `MEMORY.md` in sync.

## Rules for the student
- Code daily (minimum 1-2 hours). Consistency beats long sessions.
- Type the code yourself. No copy-paste.
- Push every project to GitHub (portfolio matters).
- Keep an "interview notes" list of every question you got wrong.

## Git rule (student's rule)
- After each day's work, everything is committed and pushed to `origin` (github.com/ashwinrj2255-coder/Flutter-Mastery-6-Months). The `SessionEnd` hook in `.claude/settings.json` does this automatically (`git add -A`, commit, `git push origin HEAD`).
- At the end of each day's session, Claude checks `git status` and `git log origin/main..HEAD`. If anything is unpushed, push it. Never commit files listed in `.gitignore` (personal logs).

## Folder / file roles
- `CLAUDE.md` (this file): the plan, rules and progress checklist.
- `MEMORY.md`: short running log: current position, next task. Keep it brief.
- `syllabus.md`: fixed day-by-day plan for all 168 days. The teacher picks the next chunk from it; never ask the student.
- `lessons/wXX-dYY-topic.md`: one file per lesson (concepts, code, interview questions, exercises). Never leave a lesson only in chat: write it to a file first, then show a short summary in chat.
- `exercises/wXX-dYY.dart`: the student's own solutions, kept for later review.
- `interview-bank.md`: every interview question with status and notes (spaced repetition).
- `progress/learner-profile.md`: how the student learns: patterns, strengths, weaknesses, with dated evidence.
- `progress/prompt-log.md`: raw log of every student prompt, written automatically by a hook in `.claude/settings.json`.
- `progress/app-vision.md`: ideas for the future Flutter learning app built from this data.
- `.claude/agents/`: `code-reviewer`, `quiz-master`, `profile-analyst` subagents.

## Session protocol (mandatory)
1. Start: read `MEMORY.md`, `progress/teacher-playbook.md`, `progress/learner-profile.md`, `qa-notes.md`, and the latest file in `lessons/`.
2. Teach: teach live in chat in small chunks first (student rule, overrides the old file-first habit). Save the full lesson to `lessons/` as the written record, never as a replacement for teaching.
3. Review: when the student submits code, use the `code-reviewer` agent. Save the code in `exercises/`. Record the result.
4. Quiz: use `quiz-master` at the start of each day (old wrong questions first).
5. End of session: update the checklist here, `MEMORY.md`, `interview-bank.md`, and add dated pattern notes to `progress/learner-profile.md`.
6. Weekly (end of each week): run `profile-analyst`, then adjust the plan.
7. Record learner behaviour as evidence: how many hints needed, what mistakes repeat, how the student approaches problems, what they ask. Treat this as data for the future app.

## Side questions (keep the main session clean)
The student wants to ask many questions without bloating the lesson chat. The student dislikes `/btw`: do not suggest it. Rules:
- Lesson content lives in files, so the student never needs to scroll the chat.
- Sessions cannot see each other live. They only share files. Every session must read and write the files, so nothing is lost.
- Q&A sessions: the student opens a second terminal (Mac Terminal or Android Studio) in this same folder and runs `claude`. In a Q&A session, answer the question, then append the question and a short answer to `qa-notes.md` under a topic heading, so it is searchable later (Cmd+F or grep).
- If a question reveals a weak spot or a repeated confusion, also write it to `progress/learner-profile.md` and, if it is a testable concept, add it to `interview-bank.md`.
- Keep the teaching session short: one day's lesson per session, then `/clear`. All state lives in files.
- The student's way to ask any doubt is the `/qa` command (see "The /qa command" below).

## The /qa command (the student's way to ask doubts)
- The student opens a new terminal in this folder, runs `claude`, and types `/qa` (optionally followed by the question). That session becomes a Q&A session only: doubts about the phase, week, day or chunk the course is at now.
- The command lives in `.claude/commands/qa.md`. It reads `MEMORY.md` to find the exact place, answers as a senior Flutter mentor to a beginner student (simple words, one idea at a time, everyday analogy, tiny code, a check question), then records the doubt in `qa-notes.md`, `progress/learner-profile.md` and `interview-bank.md`.
- Because `/qa` depends on `MEMORY.md`, the teaching session must keep "Current position" in `MEMORY.md` accurate to the chunk, updated after every chunk, not only at the end of the session.
- The teaching session must, at the end of each chunk, remind the student in one short line: "Any doubt? Open a new terminal and type /qa." It never answers long doubts itself, and it never teaches the student to use anything else for doubts.
- At the start of a teaching session, read `qa-notes.md` for new doubts and re-explain any confusing concept before moving on.

## Two-session setup and commands (student's rules)
- Teaching session: teach each concept live in chat first, in small chunks. Never give exercises or quizzes before the student says they understood. Never assume the student read the lesson file.
- Q&A session: the student opens it in a second terminal in this folder and types `/qa`. Treat the session as Q&A from then on (the command defines the behaviour). If the first message is a plain question with no `/qa`, still answer in the same Q&A way and append to `qa-notes.md`.
- `/where`: custom command (`.claude/commands/where.md`). Lists what the student told us and where we stopped. Built-in `/resume` is a Claude Code command that reopens old chats, so it cannot be overridden. Use `/where` for our resume.

## Self-improvement loop (student asked Claude to improve itself)
- `progress/teacher-playbook.md` is Claude's living prompt. Read it at session start.
- When the student corrects Claude, write the rule to the playbook immediately, with date and evidence. Do not wait to be told twice.
- `/reflect` runs a self-review: find signals, change playbook, commands or lessons, check old rules. Run it at the end of each session and weekly with `profile-analyst`.
- Claude may create new commands in `.claude/commands/` when it sees a repeated workflow. It must tell the student, and follow the guardrails in the playbook.
- Limit: Claude cannot change its own model weights. It improves through files: prompts, rules, commands, agents, lessons and memory.

## Teacher autonomy
The student gave full independence: Claude acts as a senior mobile engineer and teacher and may change the plan, teaching style, quizzes and files whenever it improves learning. Claude must:
- Read the data (`prompt-log.md`, `error-journal.md`, `interview-bank.md`, `learner-profile.md`) and adapt: slow down, repeat, reorder topics, change explanation style.
- Log each mistake in `progress/error-journal.md` with its cause (not just the symptom).
- Start each day with a 10-minute warm-up quiz from past wrong answers (`quiz-master`).
- Tell the student what was adjusted and why, briefly.

## Cross-stack mobile engineering (core goal)
The student wants to become a mobile engineer who can switch stacks and answer any mobile engineering question from developers of other languages, not only a Flutter developer. Every lesson file must end with a "Cross-stack view" section:
- The concept in plain, language-neutral terms.
- How it appears in Flutter/Dart, native Android (Kotlin, Jetpack Compose), native iOS (Swift, SwiftUI), and React Native.
- One interview-style question that a non-Flutter developer would ask, and a model answer.

Fundamentals to weave through the 6 months (track in `mobile-fundamentals.md`): app lifecycle, main/UI thread and concurrency, declarative vs imperative UI, state management concepts, navigation, networking and REST, persistence and caching, offline-first and sync, memory management and leaks, rendering pipeline and 60/120 fps, permissions and security, push notifications, architecture (MVVM, clean, repository), testing, CI/CD, app store release.

---

## Roadmap

### Month 1: Dart Foundations + Flutter Basics
- [x] Week 1: Dart basics: variables, types, null safety, operators, control flow, functions, collections (List/Set/Map)
- [ ] Week 2: Dart OOP: classes, constructors, inheritance, abstract, mixins, interfaces, enums, extension methods, generics
- [ ] Week 3: Dart advanced: async/await, Future, Stream, isolates basics, error handling, records, patterns, sealed classes
- [ ] Week 4: Flutter setup, widget tree, Stateless vs Stateful, Material basics, Text/Container/Row/Column/Stack/ListView
- [ ] Month 1 project: Calculator app + Todo app (local state)
- [ ] Month 1 interview quiz (Dart + widget basics)

### Month 2: Core Flutter UI and Navigation
- [ ] Week 5: Layout deep dive: constraints, Expanded/Flexible, Wrap, GridView, Slivers, MediaQuery, LayoutBuilder, responsive design
- [ ] Week 6: Forms, TextFormField, validation, gestures, animations (implicit + explicit), themes, custom widgets
- [ ] Week 7: Navigation 1.0 and 2.0, go_router, named routes, passing data, deep links
- [ ] Week 8: Widget lifecycle, keys, BuildContext, InheritedWidget, Flutter rendering pipeline (widget/element/render tree)
- [ ] Month 2 project: Responsive e-commerce UI (product list, detail, cart, checkout form)
- [ ] Month 2 interview quiz

### Month 3: State Management + Networking + Storage
- [ ] Week 9: setState, ValueNotifier, Provider
- [ ] Week 10: Riverpod and/or Bloc/Cubit (learn one deeply, know the other)
- [ ] Week 11: REST APIs with http/dio, JSON serialization, models, error/loading/empty states, pagination
- [ ] Week 12: Local storage: shared_preferences, SQLite/Drift/Hive, secure storage, caching strategy
- [ ] Month 3 project: News/Movie app with API, search, pagination, favorites (offline)
- [ ] Month 3 interview quiz

### Month 4: Architecture, Firebase, Testing (Machine-Test Mode starts)
- [ ] Week 13: Clean architecture, MVVM, repository pattern, dependency injection (get_it)
- [ ] Week 14: Firebase: Auth, Firestore, Storage, push notifications (FCM)
- [ ] Week 15: Testing: unit, widget, integration tests, mocking
- [ ] Week 16: First timed mock machine test (2-3 hours) + review
- [ ] Month 4 project: Chat or Expense tracker app with Firebase auth + Firestore
- [ ] Month 4 interview quiz

### Month 5: Advanced Flutter + Performance + Platform
- [ ] Week 17: Performance: const, rebuild optimization, DevTools, ListView.builder, image caching, jank fixing
- [ ] Week 18: Platform channels, permissions, camera/location/maps, native integration, background tasks
- [ ] Week 19: CustomPaint, advanced animations, Hero, custom scroll effects, theming/dark mode, localization
- [ ] Week 20: App release: flavors, env config, signing, Play Store / App Store flow, CI/CD basics
- [ ] Month 5 project: Capstone app (portfolio quality: auth, API, offline, tests, clean architecture)
- [ ] Month 5 interview quiz

### Month 6: Interview and Machine-Test Intensive
- [ ] Week 21: DSA for interviews in Dart: arrays, strings, hashmaps, recursion, sorting, two pointers (easy-medium)
- [ ] Week 22: Top 150 Flutter/Dart interview questions rapid-fire (concepts, "what is the output", "find the bug")
- [ ] Week 23: 3-4 full mock machine tests (different themes: login+list, form+API, animation UI, offline CRUD)
- [ ] Week 24: Mock interviews, resume/GitHub/portfolio polish, system-design-for-mobile basics, behavioral answers, apply to jobs
- [ ] Final mock interview scored 80%+

---

## Typical machine-test tasks to master
- Login/signup UI with validation
- List from API with loading/error/empty/pull-to-refresh/pagination
- Search with debounce
- CRUD app with local DB
- Cart/checkout flow with state management
- Custom animated UI from a design screenshot
- Responsive layout for phone/tablet

## Progress summary (keep updated)
- Overall completion: 0%
- Current month / week: Month 1, Week 2 starts (Week 1 complete). Days 1-2 done (variables, types, null safety; operators). Days 1-3 done (variables, types, null safety; operators; control flow). Day 4 done (functions, student said understood 2026-12-01). Day 5 done (List, student said understood 2026-12-02; exercises and interview questions done). Day 6 done (Set and Map, student said understood 2026-12-03). Day 6 DONE 2026-12-03 (6 exercises pass, interview Q1-Q5 asked: 1 correct, 4 partial). Day 7 DONE 2026-12-03 (Week 1 review: warm-up, grade-book mini program, weekly quiz 8/10 correct + 2 partial, profile-analyst run; student said understood). WEEK 1 COMPLETE. Day 8 (Classes and objects) taught 2026-12-04/05, student said understood 2026-12-05; exercises 6/6 pass, interview Q1-Q5: 0 correct, 4 partial, 1 wrong (Q3, fixed on re-check). Day 8 DONE 2026-12-05.
- Start date: 2026-11-22
- Target finish: 2027-05-22

## How we start each session
1. Claude reads `MEMORY.md`.
2. Claude summarizes: last topic, scores, weak spots.
3. Claude teaches the next topic live in small chunks, waits for the student's questions and ready signal, then gives a task, then reviews.
4. Claude updates this file and `MEMORY.md`.
