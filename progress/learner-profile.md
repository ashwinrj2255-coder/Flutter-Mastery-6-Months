# Learner Profile (living document)

Claude updates this after every session. Purpose: understand how the student learns, so teaching adapts, and later so the same insights can shape a Flutter learning app.

## Basics
- Level at start (2026-11-22): beginner in Dart, Flutter and Python
- Study time: 4 hours per day
- Goal: pass Flutter machine tests and interviews in 6 months, then build and release a Flutter learning app

## Learning pattern (fill with evidence, not guesses)
- How the student approaches a new problem: (not observed yet)
- Speed: (not observed yet)
- Prefers: (not observed yet)
- Gets stuck on: (not observed yet)
- Hints needed per exercise (average): (not observed yet)
- Typical mistake types: (not observed yet)

## Strengths
(none observed yet)

## Weaknesses
(none observed yet)

## Pattern-recognition notes
Record concrete observations, for example: "D3: forgot `?` on nullable type twice; same mistake as D1 ex 2." Date each one.

- 2026-11-22 (W1 D1, chunks 1-3): Student answered check questions on `final`/`const` and `int c = null` correctly first time, no hints. Said "the teaching was simple and straight to point" and had no doubts. Evidence that short chunks, one idea, tiny code and an analogy work. Skipped the chunk 1 check question and said "understood" instead.

- 2026-11-22 (W1D1 ex1-2): Check questions were easy, but first code submission did not compile. Confused `??` with ternary `? :`; skipped the print step of ex1; did not run the code before submitting; left an unused `final grade`. Pattern: understands concepts when read, slips when writing syntax. Hints used: 0 so far (review only).

- 2026-11-23 (W1D1 ex1-2, review round 4): Fixed one point per round and ignored the rest of the feedback (spacing, extra line, `Nickname: ` label). `??` fallback needed an example with a different variable before it clicked (round 4). Pattern: needs a worked analogy example, not just a hint; does not re-read the expected output exactly.

- 2026-11-23 (W1D1 interview questions): 2 correct, 2 partial. Explains ideas well in own words but vocabulary is loose (`var` "explicit", `??` "another null value") and tends to explain `!` wrongly. Needs the risk/consequence stated (crash at run time) in answers. Strength: gives real-life examples (profile name while offline).

## Week 1 analysis (2026-12-03, Days 1-7, profile-analyst weekly run)
Evidence sources: prompt-log, error-journal, interview-bank, exercises w01-d01..d07.

Repeated mistakes (counts from error-journal and prompt-log):
- `!` outcome: 8-9 slips D1-D7. Always knows the meaning ("trust me"), guesses the outcome (compile error / returns null / "ig"). D7 warm-up: finally "crash" (2026-12-03 14:14). Still unproven without a prompt.
- Exact output / required comments skipped: D1 (3), D2 (2), D3 (3), D5 prefix, D6 ex4 left a crash line live. Every day except D7 gets at least one review round for it. Checklist item "compare output letter by letter" is rarely done.
- `continue`/`break` model ("round finishes after the jump"): 4 wrong answers 11-25 to 11-26, first correct 2026-12-01, correct again 12-02 and 12-03 warm-up. Fixed by trace + real run. Treat as closed, recheck at day 14.
- `fold` param order/target: D5 ex6, D6 C4 (also called on a Map), D7 warm-up wrote `(p,sum) => p+sum` (order right, names misleading), D7 ex Job 2 correct. 3 slips then correct twice.
- Function/brace placement: D3 ex6b (`do {}` without `while;`, `{ }` after loop), D4 ex6 (4 rounds: `=>` before block, `if` without braces, no `return`, `print` outside), D4 quiz scraps (`void main(){ runapp()}`, `bark();};`). D7 ex: function outside main, correct first try. Improving.
- "Method tied to one type" belief: 4 times (2026-12-01 x2 where/map/fold "only Strings/Lists", 12-02 "any kind of strings" Q5, 12-02 `where` "yes" Strings). Not seen on D6-D7 (Map/Set work stuck). Recheck with a non-String Set.
- Index vs item, loop instead of direct access: D5 ex1 (4 rounds), D6 ex3. Gone in D7 (`grades[name] ?? 0`).
- Missing "what happens" half of an answer (consequence/error name): D1-D6 interviews, about 15 partials; 3 correct of ~22 questions on first ask.

Hints and effort:
- Review rounds per day: D1 6, D2 4, D3 ~10, D4 ~25 prompts ("check", "fix for me", "do 6 for me"), D5 ~9, D6 ~8 (ex1 first try), D7 ~8 for 4 small jobs. Day 4 is the peak: asked the teacher to write the solution 3 times; no repeat of that since.
- Asks for the answer only when stuck on structure (D4 ex6), not on syntax.

Time and pace:
- Mostly early morning (05:00-10:00: 11-24, 11-25, 12-01, 12-02, 12-03) plus afternoons. Late sessions (13:00-15:30) are longer on small errors. Long single sessions shrink answers (D3 interview: sentences became fragments after ~5 hours, 11-25 04:19 to 10:38 and beyond).
- Gaps: 11-26 to 12-01 (5 days, no prompts). Streak broken once; D5-D7 ran 3 days in a row after.
- Answers `ig` / `idk` / "no idea" when unsure: honest, but 3 of 4 warm-up answers on 11-25 were guesses.

Question styles the student asks:
- "Real app scenario?" for each rule (var, `!`, late, as, do-while): abstract rule alone does not stick.
- Vocabulary / category ("keyword or operator?", "what is label?", "what does `get` mean?", "Iterable ()").
- Checks teacher claims against earlier lessons (final vs DateTime.now, List vs Set add) and finds real imprecision. Also "how many chunks are there?" and "what does day N cover?": wants a map of the road.
- "How would you write this efficiently?" (D5): moves toward interview mindset.

Strengths:
- Concepts first try when chunk is small, one idea, tiny code. Operators, loops, switch syntax, Set/Map semantics, `RangeError` unprompted (D6).
- Runs code, pastes real errors, corrects fast once shown (re-answers same day, unprompted).
- Transfers: D7 Week-1 review ex had 4 jobs, all runnable by D7; fewer rounds; ex1 first try on D6.
- Interview answers grew longer and structured on D5 (Q1, Q3 full shape).

What worked (keep):
- Small chunks + one check question (D1 "simple and straight to point").
- Trace tables for loops (D3 C4 redo) and fold round tables; but only after a real run + analyzer warning for `continue`.
- Skeleton with comment steps + exact edits (D3 ex6b, D6 ex6 Top loop): fixed in 1 round.
- Concrete failing input ('Sam') beat prose hints (D3 ex5, D7 Job 3).
- Show code shape first, then rule (named params, `fold` via plain for-in first).
- Contrast pairs (bool vs int switch, `/` vs `~/`) and everyday analogy.
What did not work: abstract wording ("you cannot know until you open the function"), batch of tiny review rounds (fatigue), hints without a failing example.

## Teaching adjustments made
- 2026-11-23: Student was upset that `/where` asked them which concept to teach. They expect a fully prepared teacher with a fixed day-by-day syllabus. Fix: wrote `syllabus.md`, `/where` now states the next chunk and starts it.

- 2026-11-22: Student corrected me. I sent exercises before explaining the lesson. Rule from now: teach each concept live in chat first, in small chunks, and let the student ask questions. Exercises and quiz start only after the student says they understood the concepts. Never assume the student read the lesson file.

- 2026-11-22 (Q&A, W1 D1 C1): Student wrote `string` (lowercase) in the example, likely a habit from another language. Asked whether String can hold digits/symbols: unsure what quotes mean vs types. Watch for String vs int confusion and type-name capitalisation.

- 2026-11-22 (Q&A, W1 D1 C1): Second doubt on type naming (String vs int/double/bool). Calls types "literals": mixes up type vs literal vocabulary. Teaching session should define "type" vs "literal" explicitly.

- 2026-11-22 (Q&A, W1 D1 C1): Student wrote own program unprompted (good initiative). Mistake: put a String result into a bool and mixed `??` with ternary `? :` (borrowed syntax not yet taught). Cause: reaching for a "pick a word by condition" feature before learning operators; bool vs String roles unclear. Teaching session: stress bool = only true/false; introduce ternary on Day 2.

- 2026-11-22 (Q&A, W1 D1 C1): Correctly restated bool = only true/false. Asks for categories/structure of types: learns well from a grouped overview. Use grouping tables in teaching.

- 2026-11-22 (Q&A, W1 D1 C1): Said `"77.6"` is a double (wrong). Earlier correctly said `"123"` is String, so the "quotes make it a String" rule does not yet transfer to decimals. Re-explained with a label/box analogy and a code check. Watch: does quotes-rule hold for other values? Include a "spot the type" drill in the teaching session.

- 2026-11-22 (Q&A, W1 D1 C1): Compares Dart to Python to understand `var` (thinks `var` may change type like Python). Python-to-Dart comparisons help; use them in teaching. Wrong model: var = dynamic typing.

- 2026-11-22 (Q&A, W1 D1 C1): Asks about terminology and the big picture (is `var` a type? what kind of language is Dart?). Wants correct names for concepts: give the official term (keyword, type inference, statically typed) each time.

- 2026-11-22 (Q&A, W1 D1 C1): Said "var describes what type the variable can hold" (slightly off: Dart infers it). Type inference was a new term. Asked compiled vs interpreted: uses Python as reference. Book-translator analogy used.

- 2026-11-22 (Q&A, W1 D1 C1): Builds correct mental models by guessing and checking ("does it mean X?"). Guess on hot reload = interpreted was near-right; corrected to JIT. Restaurant analogy used.

- 2026-11-22 (Q&A, W1 D1 C1): Did not understand JIT vs AOT after the restaurant analogy. Wrong model: "hot reload is fast, so it must be AOT". Root cause: "fast" has two meanings (fast for developer vs fast for user). Re-explained with poster/whiteboard analogy and a two-column table. Honest "I didn't understand" is good: keep inviting it. Rule: when a concept has two meanings of one word, separate them first.

- 2026-11-22 (Q&A, W1 D1 C1): After understanding, student asked on their own how to answer JIT/AOT "professionally" in an interview. Strong interview-minded goal: after each concept, give a short model interview answer (what, why, where, how, trade-off).

- 2026-11-22 (Q&A, W1 D1 C1): Answered JIT/AOT interview question in own words: core idea correct (VM, hot reload, AOT = compile before run). Missed: trade-off, where used (debug vs release), iOS requires AOT, state is kept on hot reload. Pattern: gives mechanism but skips trade-offs and "where used". Coach: always end interview answers with a trade-off line. Status: QA-2 = partial.

- 2026-11-22 (Q&A, W1 D1 C1): Connects concepts to real commands (`flutter build apk --release`). Called a terminal command a "function": check command vs function vocabulary later (functions are Week 1).

- 2026-11-22 (Q&A, W1 D1): Understood "change value, same type" correctly on their own and asked only to confirm. Teaching is now at or near `final` vs `const`.

- 2026-11-22 (Q&A, W1 D1, final): Confused "final cannot change" with "the function result cannot change". Root cause: mixing the variable (assigned once) with the function (returns new value each call). Photo-of-a-clock analogy used. Good probing question that tests the rule with a real example. Teaching session: show `final` with DateTime.now() as the standard final-vs-const example.

- 2026-11-22 (Q&A, W1 D1): Self-summary of var/final/const: var and final correct. const described only as "constant values like pi" and missed compile-time vs run-time (the main difference from final). Pattern: states what a thing is by example but skips the distinguishing rule. Table + menu-price/receipt analogy used. Status: QA-3 pending recheck.

- 2026-11-22 (Q&A, W1 D1): Spotted an apparent contradiction (known value in `final` vs "can be unknown"). Careful reader who checks explanations against examples. Root cause: "can be" wording read as "must be". Teaching rule: say "allowed to be" explicitly, use wide-door/narrow-door picture.

- 2026-11-22 (Q&A, W1 D1): Testing every combination of var/final/const against run-time values: builds a full comparison matrix on their own. Table works well for this student.

- 2026-11-22 (Q&A, W1 D1): Asks "where is this used in real code?" Wants practical context for each keyword. Add a "where you see it in real Flutter code" line to every concept in lessons. Pencil/pen analogy used.

- 2026-11-22 (Q&A, W1 D1): Correctly predicted `String + int` fails before asking (good reasoning, applies the "type locked" rule). Their answer to "when use var" restated final/var mechanics rather than the practical rule: still check "var only when value really changes".

- 2026-11-22 (Q&A, W1 D1, null safety): Understood `?.` from the lesson and asked to confirm with own wording. Empty-box analogy from the lesson fits this student; keep using it.

- 2026-11-22 (Q&A, W1 D1, null safety): Asked for a real scenario for `!` and challenged why `?` exists if the value is sure. Good critical thinking; needs concrete use cases, not rules alone. Vending-machine analogy used. Root idea: type = what Dart can prove vs what you know.

- 2026-11-22 (Q&A, W1 D1, `late`): Asks for runnable examples of lesson statements ("show me where this happens"). Concrete crash examples work best. Reserved-seat analogy used; linked `late` to `!` as "both are promises".

- 2026-11-22 (Q&A, W1 D1): Asked meaning of explicit/implicit type (terminology gap, term appeared in lesson). Mapped it to earlier "type inference". Teaching session: define terms before first use; student asks when a new word appears.

- 2026-11-22 (Q&A, W1 D1): Wrongly linked "implicit" with API values. Mixed up how a variable is declared with where its value comes from. Parcel/shelf-label analogy used. Pattern: connects new terms to real-world app scenarios, sometimes over-generalising. Recheck.

- 2026-11-23 (Q&A, W1 D1, `late`): Asks for real mobile-app scenarios for each concept (third time). Strong pattern: abstract rule alone does not stick; a real app example does. Teaching rule: give one Flutter app scenario with every concept.

- 2026-11-23 (Q&A, W1 D1, `late`): Applied `late` to own login-screen idea (two controllers) without help: good transfer. Unclear on lifetime (declared vs created vs used). Use a 3-moment timeline when teaching variable lifetime.

- 2026-11-23 (Q&A, W1 D1, `late`): The Flutter-controller example was too far from what is taught; student asked for a better one. Prefer examples using only already-taught Dart (no classes/Flutter) for early concepts. School ID card analogy used.

- 2026-11-23 (W1 D2, Chunk 0 warm-up): Picked `??` over `!` with a correct reason (value may be null, show a default). Again did not answer the second half ("what happens with the other one": crash at run time). Third time the risk/consequence part is missing. Teaching: ask the consequence as its own separate check question.

- 2026-11-23 (Q&A, W1 D2 C1, `~/`): Thought `~/` rounds and asked how a tie (2.5) picks 2 or 3. Wrong model: "keep the whole number" read as "round to nearest". Good precise thinking: spotted the tie case on their own. Fix: say "cut off / chop the decimal", never "keep the whole number". Chocolate-shop analogy used.
- 2026-11-23 (Q&A, W1 D2 C1, `~/`): Check `19 ~/ 5` answered correctly (3, "ignore the decimal part") after one explanation. Doubt cleared; the "chop, not round" wording worked.
- 2026-11-23 (W1 D2, Chunk 1): Correct rule (`/` gives double, cannot go into int), first try, no hints. Slips: wrote result 2.0 instead of 5.0 (did not compute the actual value), and said the compile error is "returned" (mixes compile time and run time words). Watch the compile-time vs run-time vocabulary.
- 2026-11-24 (W1 D2, Chunk 4): Gave only the output (`pass`), skipped the "fix the line" half of the task. Second time a two-part question got a one-part answer (see Chunk 0). Teaching: split two-part checks into two numbered questions.
- 2026-11-24 (Q&A, W1 D2 C5, `is`/`is!`/`as`): Asked whether these are "keywords or operators". Third vocabulary/category doubt (earlier: is `var` a type?, explicit vs implicit). Pattern: wants the correct name for every piece of syntax, likely for interviews. Answer given: what it is (keyword) vs what job it does (operator).
- 2026-11-24 (Q&A, W1 D2 C5, `as`): "Why would anyone use `as` if we can see the value?" Wrong model: toy examples with a visible value look like real code. Fourth "real use case?" doubt (var, `!`, `late`, now `as`). Linked `as` to `!` as "both are promises", plus parcel analogy. Did not answer the previous check question (keyword vs operator) before asking a new doubt.
- 2026-11-24 (Q&A, W1 D2 C5, `as`): Check answered correctly first try ("`is` first, to check before casting so it doesn't crash"). Gave the consequence (crash) without being asked separately: improvement on the "skips the risk part" pattern. Doubt cleared.
- 2026-11-24 (Q&A, W1 D2 Ex1): Stuck on the percent-discount math (0.1 = 10%), not on Dart. Asked for the formula instead of guessing. Gave the math in 3 steps with different numbers and left the Dart line to the student. Watch: math word problems may block machine-test tasks (cart, checkout); give the formula in plain steps when a task needs math.
- 2026-11-24 (W1 D2 exercises): Operators themselves all correct (`&&`, `!`, `? :`, `??`, `is`, `as`); ran the code and pasted the real error. Misses: hardcoded literals instead of declared variables (ex2 gave wrong output), swapped variable names (ex1), ignored exact output format and required comments. Same family as Day 1: concepts fine, task-reading discipline weak. Teaching: give a pre-submit checklist (1 run it, 2 compare output to the task line by line, 3 every declared variable is used, 4 comments done).
- 2026-11-24 (W1 D2 re-review): Fixed 4 of 5 points in one round (names, format, variables, type comment): better than Day 1 (6 rounds). Skipped the ex3 trace comment again and left a stray `print(total)`. Comment requirements are the repeated skip.
- 2026-11-24 (Q&A, W1 D2 Ex3): Wanted the step values printed on one horizontal line. Goes beyond the task (task asks only the final value + comment): cares about readable output. Did not answer the previous check (500 x 0.2 discount) before the next doubt: second skipped check today.
- 2026-11-24 (W1 D2 interview questions): 1 correct, 3 partial. Explains the idea but drops the consequence/risk (the `!` crash, 4th time), swaps `is` and `as` jobs, writes "ig" when unsure. Answer shape to coach: what it is, the difference, what happens if wrong. Day 2 exercises took 4 review rounds (Day 1: 6).
- 2026-11-24 (W1 D2, end): Re-answered wrong interview points same day, unprompted, and guessed `!` on null "returns null" (mixed with `?.`). Corrects fast once shown; guesses outcomes instead of recalling. Run the code to show the real result: works well.
- 2026-11-25 (W1 D3 C4 check): Both parts wrong. `continue` skip was right (3 missing in part 1), but printed 5 after `break` and printed 3 after `break` at 3. Wrong model: "`break` stops after this round finishes". Answered both numbered parts this time (two-part split worked). Fix: round-by-round trace table, then let the student redo part 2 with the same method.
- 2026-11-25 (W1 D3 C4 redo): After one trace table, redid part 2 correctly (`1, 2`). Skipped writing the table that was asked for: gave only the final answer. Trace tables fix loop-flow errors fast.
- 2026-11-25 (W1 D3 C5 `do-while`): Both check parts correct first try, no hints (`5`, nothing). The 'smallest number of runs' table plus a contrast pair worked.
- 2026-11-25 (W1 D3 C6 switch expression): Output right first try. Part 2 right result, wrong reason: 'a switch cannot be written without a default' (guess, wrote 'ig'). Missed the exhaustive idea (cases must cover every value of the type). Was honest that they did not know, which is good. Fix: bool (2 values, no `_` needed) vs int (endless values) contrast, verified with `dart analyze`.

- 2026-11-25 | W1D3 C6 (Q&A) | Asked why a switch must cover every value, linking it to default. Cause of confusion: saw default as the rule, not as the tool that satisfies the rule. Right instinct: asked "why" and connected it to default. Fix: rule = every input needs a matching case; `_` is one way to do it; bool needs none.
- 2026-11-25 | W1D3 C6 (Q&A) | After a vending-machine analogy, the student answered the bool check correctly with a right reason. Analogy plus a small check worked.
- 2026-11-25 (Q&A, W1 D3 C6): Asked why a switch must cover every value; linked it to default on their own. Follow-up: correctly said a bool switch with only `true` fails. Exhaustive rule now understood.
- 2026-11-25 (W1D3 exercises, review 1): 2 of 6 pass first try (ex2, ex4a), 6a pass, 6b not done yet. Repeats the exact-output weak spot (leading spaces, missing `Status: ` prefix, `Checked: Meena` not `Found Meena`) and ignores asked variable names (`result` vs `label`), even with the checklist given. New: `i++` on a `for-in` variable (classic-for habit), and ex5 logic passes only by coincidence (break on the last item). Strength: copied the real switch-expression error exactly; loops and switch syntax are all right.
- 2026-11-25 (W1D3 re-review 2): Fixed 5 points (value 350, 2 leading spaces, `label`, removed `i++`, `price` name). Not fixed: line 12 space, `else`, same `status` in ex3, ex5 logic, 6a `!=`. New regression: put `Status: ` into ex2's print too (ex2 must print `On the way`), and into the ex3 case string instead of the print line. Same as Day 1/2: fixes part of the list per round, skips the rest. Ex5 (the one marked 'wrong') untouched.
- 2026-11-25 (W1D3 re-review 4): ex3, 4b, 6a fixed in one round, all exactly as hinted. Ex5 (the only 'wrong logic' item) left untouched for 3 rounds while easier fixes were done: likely stuck or avoiding it. Gave a target trace table (round by round) instead of the answer, since trace tables worked in Chunk 4.
- 2026-11-25 (W1D3 re-review 5, ex5): Added a Meena branch but kept `break` on John: patched the old code instead of rebuilding from the trace table. Did not see that `break` belongs where the search ends. Extra colon (`Found: Meena`): exact-output slip again. Old output comments left stale.
- 2026-11-25 (W1D3 re-review 6, ex5): Logic fixed after the 'Sam' test showed the bug: a concrete failing input worked where the hint did not. Colon and comments still skipped (exact-output + comments pattern, again).
- 2026-11-25 (W1D3 ex5): Declined the last fixes (colon, comments): "this is enough". Logic done, wants to move on. Accepted; cosmetic and comment items noted as open. Possible review fatigue after 6 rounds: next time batch all fixes in one list from round 1.
- 2026-11-25 (W1D3 ex6b, first try): Asked "tel whats the prob" instead of reading the compile error. Built two loops for one job; endless `while` with no change inside. Syntax trap from Chunk 5 (`;` after `while (...)`) missed in practice although taught. Combining 3 steps in one loop body is the hard part: give a comment skeleton.
- 2026-11-25 (W1D3 ex6b try 2): Skeleton worked: loop logic right in one round. Wrapped the after-loop if/else in `{ ... };` (thinks the block belongs to the `while`?); hardcoded `2` again instead of `$attempts`.
- 2026-11-25 (W1D3 exercises, end): Done after ~10 review rounds (Day 1: 6, Day 2: 4): more rounds because rounds were small, one or two items each, often 'check now' after one fix. Hard part was ex5/ex6b logic (where `break` goes, one loop doing 3 steps). Concrete failing input ('Sam') and a comment skeleton unlocked both. Exact-output and comment items still the most skipped.
- 2026-11-25 (W1D3 interview Q1): Difference correct, in own words. Could not name a real case for `do-while` minutes after coding one (retry login). Pattern: does not carry what the exercise was for into the theory answer. Teaching: after each exercise, say in one line 'this exercise IS the interview example for X'.
- 2026-11-25 (W1D3 interview Q3): Answered both parts in 5 words, ideas correct. Answers getting shorter late in a long session (fatigue?). Consequence missing again (compile error when a case is missing): 6th time across D1-D3.
- 2026-11-25 (W1D3 interview, all 4): 0 correct, 4 partial. Core rules right every time; drops the 'real case' or 'consequence' half each time. Answers shrank from full sentences (Q1) to fragments (Q3, Q4) as the long session went on. Next warm-up: ask the missing halves as their own questions.
- 2026-11-25 (W1D4 warm-up): 1 correct (do-while real case: 'action before checking, login'), 2 when-only (compile time / run time right, 'what happens' left out: no 'compile error', no 'crash'), 1 wrong (`continue`: 'lines below may run if there is a condition after continue', 3rd time). 'ig' on 3 of 4 answers: guesses instead of recalling. Fix for `continue`: a run trace where the `if` BEFORE `continue` decides, and code AFTER `continue` never runs.
- 2026-11-25 (W1D4 warm-up, `continue` re-check): Answered `B 1 A B2B3` (expected `B 1`, `B 3`). Printed both the line after `continue` and the rest of round 2. 4th time with the same model: 'the round finishes after a jump'. The trace table did not fix it. Next: run the real code plus the analyzer's `dead_code` warning, and use a 'skip to the next song' analogy.
- 2026-11-26 (Q&A, W1 D4 C3, named parameters): Understood positional and the first half, lost the thread at the sentence "you cannot know until you open the function" (abstract wording, no example first). Asked for a clearer explanation in plain words. Teaching rule: for parameter styles, show one real call first, then the rule; avoid "you must open X" phrasing.
- 2026-12-01 (W1D4 warm-up + interview): Warm-up: `continue` correct for the first time (A1 B1 A3 B3). `!` crash named. Switch-expression: right result, thin reason, no fix given. Loop-to-app-case (Q4) failed until I gave a table ("do I know the count?") then 2 of 3 right. Interview Q1-Q4: 1 correct, 3 partial. Named parameters examples had no `{ }` or `name:` before the review: pattern is reusing the positional shape for new syntax. Said "ohh okay i understood it now clearly" after seeing a correct shape: needs the code shape first, then explanation.

- 2026-12-01 (Q&A, W1 D5 C1): Asked if a List can hold symbols and `"787.9"`. Second time the student probes "which characters can a String hold" (first: 2026-11-22). Shows a lingering doubt on quotes = String. Answered with the quotes rule and a List<String> example.
- 2026-12-01 (Q&A, W1 D5 C1): Asked "are where/map/fold only for Strings?" then "only for Lists?". Looks for the one type each method belongs to. Taught: methods belong to a family (Iterable: List and Set), not one type. Re-check when Day 5 Chunk 4 is taught: show the same method on a List<int> and a List<String>.
- 2026-12-02 (Q&A, W1 D5 C4b): Asked if `where` can also return another type. Mixed up the `map` property (changes type) with `where` (filter only). Third "which method does what" doubt in two days (see where/map/fold "only Strings/Lists"). Fix: sieve (where) vs converter (map), shown side by side with the types printed.
- 2026-12-02 (Q&A, W1 D5 C4c): Thought the `0` in `fold(0, ...)` was an index. Cause: every `0` seen so far in Day 5 meant "first position". Reads a number by the meaning it had before, not by where it sits in the call. Fix: cash box start value, then `fold(1000, ...)` contrast. Teaching rule: when a literal has a new job, say which argument it is and name the job before the example.
- 2026-12-02 (Q&A, W1 D5 C4c, 2nd doubt on `fold`): Round table alone did not explain how `fold` works; the student needs the loop they already know first. Teaching rule: for any new higher-order method, show the plain `for-in` version first, then the method as "the same loop in one line", with each part labelled. Needs code shape first, then explanation (same as 2026-12-01).
- 2026-12-02 (Q&A, W1 D5 C4): Read "Iterable" plus "round brackets" as one thing, "Iterable ()". Cause: I used the type name and the print format in the same sentence without separating them. Teaching rule: introduce a new type name on its own line (with a tiny example) before mentioning how it prints.

- 2026-12-02 (W1D5 exercises + interview): Exercises: 6 pass; ex1 took 4 rounds (loop instead of direct index, compared item with index, `$songs[$i]`), ex2-6 passed first try or with one prefix fix: faster than Days 1-4. Asked 'how would you write this efficiently?': good sign, wants better solutions. Misunderstood 'reuse the Exercise 1 loop' as 'copy-paste Exercise 1': read the task literally, ask 'which exercise is this task?'. Interview: Q1, Q3 correct with full shape (answers long and structured, better than Day 3). Q2, Q4, Q5 partial: gives symptom or rule, skips the mechanism (Iterable, RangeError name, 'new result'). Third 'any kind of strings' slip (Q&A twice, Q5): belief that methods are tied to Strings persists despite List<int> exercises.

- 2026-12-03 (Q&A, W1D6 C1): Student caught an imprecise teacher sentence ("add/contains work the same way") by comparing List and Set behaviour. Strength: checks claims against what was learned before. Teacher rule: say "same call, different rule" when comparing List and Set.
- 2026-12-03 (W1D6 exercises + interview): 6 exercises pass; ex1 first try, ex3 looped instead of direct `scores['Raj']` (D5 ex1 habit, 2nd time), ex4 left the crash line live, ex5 `fold` params swapped (4th time), ex6 counting loop first try and Top loop after a skeleton. Interview: 1 correct, 4 partial. Rules right, consequence wrong or missing: said `!` is a compile error (8th `!` slip, knows the meaning, guesses the outcome). Strength: `RangeError` named unprompted; applies review fixes in 1 round. Teacher slip: my unclear ex5 review cost an extra round: say exactly which loop gets which fix.
- 2026-12-05 (Q&A, W2D8 C3 `this`): Did not understand why `name = name` leaves the field unchanged ("isn't that logically right too?"). Wrong model: Dart reads the two sides by meaning (left = field, right = parameter), the way a person would. Missing idea: when two names are the same, the nearest one wins, so inside the method `name` is the parameter on both sides. Explained with the "two people called Ravi" analogy plus a `newName` version with no clash. Same family as earlier doubts: assumes the code does what the reader means, not what the rules say (see `e.key` "loops all keys").
- 2026-12-05 (W2D8 warm-up + Chunks 1-3): Warm-up 2/5 first try; `continue` flipped to "skips the line above too" (fixed after the real run), `.toList` without `()` and `e.key` "loops all keys" (both 2nd-3rd time). Chunks 1-3: concept checks right first try (class/object/instance, methods 100/20, `this` Kochi). Weak spot: outcome guessing (compile vs run time) twice; a one-line sorting rule fixed it 3/3. Strengths: caught my incomplete check snippet ("error?"), gave two fixes for the `this` bug unprompted. Carried "" from a String example to an int field (reads by the last example seen).
- 2026-12-05 (Q&A, W2D8 C4b getter): Asked if using `_balance` from another file is "a getter" and using it in the same file is "a setter". Wrong model: mixed 4a (privacy, which depends on the FILE) with 4b (getter, which is a member of the class), and guessed that setter is the same-file case. Getter and setter were heard as names for WHERE code runs, not for WHAT it does (read vs write). Explained with locked room (`_balance`), display window (getter) and deposit counter (setter), plus code where `w._balance` (direct) and `w.balance` (getter) sit side by side. Teaching hint: when one chunk adds a rule about location (`_`), say clearly that the next idea (getter/setter) is NOT about location.
- 2026-12-05 (Q&A, W2D8 C4b, follow-up): "If a getter lets other files read it, what is `_` even for? Private is to keep the value in the file." Model: private = secret, the value must never leave the file. Missing idea: private stops direct WRITES (and reads) from outside, so the class controls what is shown and how it changes. Second doubt in a row on `_` vs getter, so the purpose of `_` was not clear from 4a. Strength: spotted a real contradiction and asked "why", a good design question. Playbook note added.
- 2026-12-05 (Q&A, W2D8 Ex3, `this` second doubt): "Didn't know what to do in Ex3 until told to use `this` ... still didn't grasp the concept tbh." Chunk 3 checks were right (Kochi, fix with `this.city`), but the student copied the pattern without the idea: could apply `this.x = x` when told, could not choose it alone. The first Q&A analogy (two Ravis, "nearest name wins") did not land. New try: `this` = the object before the dot; substitute `e` for `this` (`this.name = name` is `e.name = 'Ann'`), linked to `a.title = ...` from Ex1. Evidence that check answers can pass on pattern matching without the model: ask "why" or "which object" in checks.
- 2026-12-05 (Q&A, `this` result): Check answered CORRECTLY first try ("this means p, it sets p.city to Pune"). The substitution picture (`this` = object before the dot, `this.city` = `p.city`) worked where "nearest name wins" did not. Concrete substitution beats an abstract scope rule for this student.
- 2026-12-05 (W2D8 exercises 1-6, in progress): Ex1-Ex4 pass in 2-3 rounds each; Ex5 (setter) 4 rounds. Repeating today: method called without `()` (3x), assigning to the parameter instead of the field (`value = value`, `amount += balance`), patching main to fit the output (ex4 reset called 3 times), reading `_field` from main. Concrete failing inputs and line-by-line trace tables unlocked ex4 and ex5 in one round each. Applies a full MUST-FIX list in one round when it is short (ex1, ex2: 6/6).
- 2026-12-05 (W2D8 end): Day 8 done in one long session. Concept checks mostly right first try; exercises 6/6 (2-4 rounds each). Interview: 0 correct, 4 partial, 1 wrong: knows definitions, drops exact error/outcome and call shapes. Repeat of the self-assign bug (`value = value`, `variable = variable`) in exercise AND interview answer: the Chunk 3 rule is understood when asked directly (re-check right) but not applied when writing code. Next: warm-up asks for code written by the student, not only definitions.

- 2026-12-05 (Q&A, Day 9 Chunk 2): Asked again whether named parameters care about position. The same doubt was cleared for functions on 2026-11-26 (Day 4). Pattern: a rule learned in one context (functions) is not transferred to a new context (constructors) automatically. The student re-asks when the syntax looks different (`this.title` inside `{ }`). What was used: the bus seats vs labelled form analogy, plus a side-by-side positional `User(30, 'Asha')` compile error.
