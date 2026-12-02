// Week 1, Day 5: List exercises
// Student solutions go below each exercise comment. Run with: dart run exercises/w01-d05.dart
// Write every output line exactly as the task says. Copy the real run output into comments.
// Before submitting: 1 run it, 2 compare output to the task letter by letter, 3 use every variable you declare, 4 comments done.

void main() {
  // Exercise 1 (create, index, length):
  // Make List<String> songs = ['Kesariya', 'Tum Hi Ho', 'Apna Bana Le'];
  // Print: First: Kesariya
  // Print: Last: Apna Bana Le   (use length, not the number 2)
  // Print: Count: 3

  List<String> songs = ['Kesariya', 'Tum Hi Ho', 'Apna Bana Le'];
  for (var i=0;i<songs.length;i++){
    if(songs[i] == songs[0]){
      print("First: ${songs[i]}");
    }
    else if(songs[i] == songs[songs.length -1]){
      print("Last: ${songs[i]}");
    }
    else{
      continue;
    }
  }
  print("Count: ${songs.length}");
  // Exercise 2 (change a list):
  // Start: List<String> todos = ['milk', 'bread'];
  // add 'eggs', insert 'rice' at index 0, remove 'bread'.
  // Print the list: [rice, milk, eggs]
  // Print: Has milk: true   (use contains)

  List<String> todos = ['milk', 'bread'];
  todos.add("eggs");
  todos.insert(0, "rice");
  todos.remove("bread");
  print(todos);
  print("Has milk: ${todos.contains("milk")}");

  // Exercise 3 (loop):
  // Print each song with a number using an indexed for loop:
  // 1. Kesariya
  // 2. Tum Hi Ho
  // 3. Apna Bana Le

  for (var i = 0;i<songs.length;i++){
    print("${i + 1}. ${songs[i]}");
  }

  // Exercise 4 (where):
  // List<int> prices = [120, 45, 300, 80, 99];
  // Keep prices under 100. Print: Cheap: [45, 80, 99]

  List<int> prices = [120, 45, 300, 80, 99];
  List<int> cheap = prices.where((p) => p<100).toList();
  print("Cheap: ${prices.where((p) => p<100).toList()}");

  // Exercise 5 (map):
  // Turn prices into labels. Print: [₹120, ₹45, ₹300, ₹80, ₹99]

  print(prices.map((p) => '₹$p').toList());


  // Exercise 6 (fold + combine):
  // Print the total of ALL prices: Total: 644
  // Then print the total of only the cheap prices (use where then fold): Cheap total: 224

  print("Total: ${prices.fold(0,(p,sum) => p + sum )}");

  print("Cheap total: ${cheap.fold(0,(p,sum) => p + sum )}");



}
