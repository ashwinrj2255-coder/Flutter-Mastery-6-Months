// Week 1, Day 6: Set and Map exercises
// Student solutions go below each exercise comment. Run with: dart run exercises/w01-d06.dart
// Write every output line exactly as the task says. Copy the real run output into comments.
// Before submitting: 1 run it, 2 compare output to the task letter by letter, 3 use every variable you declare, 4 comments done.

void main() {
  // Exercise 1 (Set, unique tags):
  // Start: var tags = {'dart', 'flutter', 'dart', 'ui'};
  // add 'flutter' and 'mobile'.
  // Print: {dart, flutter, ui, mobile}
  // Print: Count: 4
  // Print: Has ui: true   (use contains)

  // Exercise 2 (Set from a List):
  // Start: List<int> ids = [3, 1, 3, 2, 1];
  // Make a Set from it with one call: ids.toSet()
  // Print the Set, then print how many duplicates were removed (list length minus set length).
  // Output: {3, 1, 2}
  //         Duplicates removed: 2

  // Exercise 3 (Map, read and change):
  // Start: Map<String, int> scores = {'Ann': 80, 'Raj': 65};
  // add 'Meena': 90, change 'Raj' to 70, remove 'Ann'.
  // Print: {Raj: 70, Meena: 90}
  // Print: Raj: 70   (read it with scores['Raj'], not typed by hand)

  // Exercise 4 (Map lookup is nullable):
  // Start: Map<String, int> stock = {'apple': 5, 'mango': 2};
  // a) int kiwi = stock['kiwi'] ?? 0;  Print: Kiwi: 0
  // b) int? pear = stock['pear'];       Print: Pear: null
  // c) Write the line  int bad = stock['pear']!;  as a comment, run it once in a separate try,
  //    and copy the real error text into a comment. Then keep the line commented out.

  // Exercise 5 (loop a Map):
  // Start: Map<String, int> prices = {'pen': 10, 'book': 50, 'bag': 300};
  // a) Print every pair as: pen: 10   (use entries)
  // b) Print only items under 100 as: pen   (loop over entries, use if)
  // c) Print: Total: 360   (values + fold)

  // Exercise 6 (mini app: word counter):
  // Start: List<String> words = ['a', 'b', 'a', 'c', 'a', 'b'];
  // Build Map<String, int> counts so that each word maps to how many times it appears.
  // Hint steps: for each word, counts[word] = (counts[word] ?? 0) + 1;
  // Print: {a: 3, b: 2, c: 1}
  // Then print the most frequent word as: Top: a
}
