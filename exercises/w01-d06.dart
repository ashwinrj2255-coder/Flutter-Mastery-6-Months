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
  var tags = {'dart', 'flutter', 'dart', 'ui'};
  tags.add("flutter");
  tags.add("mobile");
  print(tags);
  //{dart, flutter, ui, mobile}
  print("Count: ${tags.length}");
//Count: 4
  print("Has ui: ${tags.contains('ui')}");
//Has ui: true

  // Exercise 2 (Set from a List):
  // Start: List<int> ids = [3, 1, 3, 2, 1];
  // Make a Set from it with one call: ids.toSet()
  // Print the Set, then print how many duplicates were removed (list length minus set length).
  // Output: {3, 1, 2}
  //         Duplicates removed: 2

  List<int> ids = [3, 1, 3, 2, 1];
  Set<int> sets = ids.toSet();
  print(sets);
  //{3, 1, 2}
  print("Duplicates removed: ${ids.length - sets.length}");
//Duplicates removed: 2

  // Exercise 3 (Map, read and change):
  // Start: Map<String, int> scores = {'Ann': 80, 'Raj': 65};
  // add 'Meena': 90, change 'Raj' to 70, remove 'Ann'.
  // Print: {Raj: 70, Meena: 90}
  // Print: Raj: 70   (read it with scores['Raj'], not typed by hand)
  Map<String, int> scores = {'Ann': 80, 'Raj': 65};
  scores['Meena'] = 90;
  scores['Raj'] = 70;
  scores.remove('Ann');
  print(scores);
//{Raj: 70, Meena: 90}
  print("Raj: ${scores['Raj']}");
  //Raj: 70
//or the below one top is the best way according to your question
  //for(var entry in scores.entries){
   // if(entry.key == "Raj"){
      //print("${entry.key}: ${entry.value}");
   // }
  //}
  //Raj: 70

  // Exercise 4 (Map lookup is nullable):
  // Start: Map<String, int> stock = {'apple': 5, 'mango': 2};
  // a) int kiwi = stock['kiwi'] ?? 0;  Print: Kiwi: 0
  // b) int? pear = stock['pear'];       Print: Pear: null
  // c) Write the line  int bad = stock['pear']!;  as a comment, run it once in a separate try,
  //    and copy the real error text into a comment. Then keep the line commented out.
  Map<String, int> stock = {'apple': 5, 'mango': 2};
  int kiwi = stock['kiwi'] ?? 0;
  print("Kiwi: $kiwi");
//Kiwi: 0
  int? pear = stock['pear'];
  print("Pear: $pear");
//Pear: null
  //int bad = stock['pear']!;
  //print("$bad");
  //Unhandled exception:
  // Null check operator used on a null value
  // #0      main (file:///Users/user/Flutter-Mastery-6-Months/exercises/w01-d06.dart:71:26)
  // #1      _delayEntrypointInvocation.<anonymous closure> (dart:isolate-patch/isolate_patch.dart:313:19)
  // #2      _RawReceivePort._handleMessage (dart:isolate-patch/isolate_patch.dart:192:12)

  // Exercise 5 (loop a Map):
  // Start: Map<String, int> prices = {'pen': 10, 'book': 50, 'bag': 300};
  // a) Print every pair as: pen: 10   (use entries)
  // b) Print only items under 100 as: pen   (loop over entries, use if)
  // c) Print: Total: 360   (values + fold)
  Map<String, int> prices = {'pen': 10, 'book': 50, 'bag': 300};
  for (var price in prices.entries){
    print("${price.key}: ${price.value}");  }
  //pen: 10
  // book: 50
  // bag: 300
  for (var price in prices.entries){
    if(price.value < 100){
      print(price.key);    }
  }
  //pen: 10
  // book: 50
  print("Total: ${prices.values.fold(0, (sum,p) => sum+p)}");
  //Total: 360

  // Exercise 6 (mini app: word counter):
  // Start: List<String> words = ['a', 'b', 'a', 'c', 'a', 'b'];
  // Build Map<String, int> counts so that each word maps to how many times it appears.
  // Hint steps: for each word, counts[word] = (counts[word] ?? 0) + 1;
  // Print: {a: 3, b: 2, c: 1}
  // Then print the most frequent word as: Top: a

  List<String> words = ['a', 'b', 'a', 'c', 'a', 'b'];
  Map<String, int> counts = {};

  for(var word in words){
    counts[word] = (counts[word] ?? 0) + 1;
  }
  print(counts);
//{a: 3, b: 2, c: 1}
  String topWord = '';
  int maxCount = 0;

  for (var entry in counts.entries) {
    if (entry.value > maxCount) {
      maxCount = entry.value;
      topWord = entry.key;
    }
  }

  print('Top: $topWord');
  //Top: a

}
