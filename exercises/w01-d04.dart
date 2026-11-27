// Week 1, Day 4: Functions exercises
// Student solutions go below each exercise comment. Run with: dart run exercises/w01-d04.dart
// Write every output line exactly as the task says. Copy the real run output into comments.

void main() {
  // Exercise 1 (positional + return):
  // Write int priceWithTax(int price) that returns price + 18.
  // Print: Total: 118   (for price 100)
  int priceWithTax(int price) => price + 18;
  print('Total: ${priceWithTax(100)}');

  // Exercise 2 (optional positional):
  // Write String greet(String name, [String title = 'Mr']) returning 'Hello $title $name'.
  // Print: Hello Mr Ashwin
  // Print: Hello Dr Ashwin   (title passed)
String greet(String name , [String title = 'Mr']) => "Hello $title $name";
print(greet("Ashwin"));
print(greet("Ashwin","Dr"));

  // Exercise 3 (named + required, price calculator):
  // Write double finalPrice({required double price, required int qty, double discount = 0.0})
  // returning price * qty - discount. (discount is a plain amount here)
  // Print: Final: 150.0   for price 50, qty 3, no discount
double finalPrice({required double price,required int qty, double discount = 0.0}) => price * qty - discount;
print("Final: ${finalPrice(price: 50, qty: 3)}");
  // Exercise 4 (arrow):
  // Write String shout(String s) using =>, returning s.toUpperCase().
  // Print: HELLO
String shout(String s) => s.toUpperCase();
print(shout("hello"));
  // Exercise 5 (callback):
  // Write void repeat(int times, void Function() job) that calls job `times` times using a for loop.
  // Call it with times 3 and a callback that prints: tick
  // Expected: tick printed 3 times.
void repeat(int times, void Function() job) {
  for(var i =0; i<times ; i++){
    job();
  }
}
  repeat(3, () => print('tick'));


  // Exercise 6 (mini program, all together):
  // Write a greeting builder with required named parameters:
  //   String buildGreeting({required String name, String? title, bool loud = false})
  // title is optional (null means no title). loud = true makes the result uppercase.
  // Print: Hello Ash        (buildGreeting(name: 'Ash'))
  // Print: Hello Dr Ash     (title: 'Dr')
  // Print: HELLO DR ASH     (title: 'Dr', loud: true)
  // Then also call repeat (exercise 5) with times 2 and a callback that prints a greeting.
  String buildGreeting({required String name,String? title,bool loud = false}) {
    var result = name;
    if(title!=null) {
      result = '$title $name';
    }
    result = 'Hello $result';
    if(loud) {
      result = result.toUpperCase();
    }
    return result;
  }

  print(buildGreeting(name: "Ash"));
  print(buildGreeting(name: "Ash",title: "Dr"));
  print(buildGreeting(name: "Ash",title: "Dr",loud: true));
  repeat(2, () => print(buildGreeting(name: "Ash")));
}


//user@USERs-MacBook-Air Flutter-Mastery-6-Months % dart run exercises/w01-d04.dart
// Total: 118
// Hello Mr Ashwin
// Hello Dr Ashwin
// Final: 150.0
// HELLO
// tick
// tick
// tick
// Hello Ash
// Hello Dr Ash
// HELLO DR ASH
// Hello Ash
// Hello Ash