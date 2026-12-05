// Week 2, Day 8: Classes and objects exercises
// Student solutions go below each exercise comment. Run with: dart run exercises/w02-d08.dart
// Write every output line exactly as the task says. Copy the real run output into comments.
// Before submitting: 1 run it, 2 compare output to the task letter by letter, 3 use every variable you declare, 4 comments done.
//
// LAYOUT (important):
//   class Book { ... }        <- every class goes up here, OUTSIDE main
//   class CartItem { ... }
//   ...
//   void main() {             <- main is at the bottom
//     // Exercise 1 code      <- objects are created and used inside main
//   }
// Methods, getters and setters go INSIDE their class braces { }.
// One file: `_` fields can still be reached from main here. Do NOT do that: use the getter.

// ===== CLASSES (write them here) =====

// Exercise 1 class: Book
// Fields: String title = '';  int pages = 0;

// Exercise 2 class: CartItem
// Fields: name (String), price (int), qty (int), each with a starting value.
// Method: int total() returns price * qty.
// Method: String label() returns for example 'Pen x3 = 30' (use total() inside it).

// Exercise 3 class: Profile
// Fields: String name = '';  String city = '';
// Method: void update(String name, String city) sets BOTH fields. Parameter names must stay `name` and `city` (use this).

// Exercise 4 class: Counter
// Private field: int _count = 0;
// Getter: count (read-only).
// Methods: void increment() adds 1. void reset() sets it back to 0.

// Exercise 5 class: Stock
// Private field: int _items = 0;
// Getter: items.
// Setter: items. If the new value is negative, print 'Stock cannot be negative' and do NOT change _items.

// Exercise 6 class: Wallet
// Private field: int _balance = 0;
// Getter: balance.
// Method: void deposit(int amount) adds amount.
// Method: bool withdraw(int amount): if amount is more than the balance, return false and change nothing;
//         otherwise take it out and return true.

void main() {
  // Exercise 1 (class, fields, two objects):
  // Make two Book objects: 'Dart Basics' with 120 pages, 'Flutter UI' with 250 pages.
  // Output:
  // Dart Basics: 120 pages
  // Flutter UI: 250 pages

  // Exercise 2 (methods):
  // Make a CartItem: name 'Pen', price 10, qty 3. Print label(), then the total.
  // Output:
  // Pen x3 = 30
  // Total: 30

  // Exercise 3 (this):
  // Make a Profile, call update('Ann', 'Kochi'), print it, then update('Ann', 'Delhi'), print again.
  // Output:
  // Ann from Kochi
  // Ann from Delhi

  // Exercise 4 (private field + getter + methods):
  // Make a Counter, call increment() 3 times, print, reset(), print.
  // Output:
  // Count: 3
  // Count: 0

  // Exercise 5 (setter with a guard):
  // Make a Stock. Set items to 12, then to -4, then print.
  // Output:
  // Stock cannot be negative
  // Stock: 12

  // Exercise 6 (mini wallet, everything together):
  // Make a Wallet, deposit 100, print balance, withdraw 30, withdraw 500, print balance.
  // Print each withdraw result.
  // Output:
  // Balance: 100
  // Withdraw 30: true
  // Withdraw 500: false
  // Balance: 70
}
