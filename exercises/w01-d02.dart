// Week 1, Day 2: operators. Type your own solutions here.
void main() {
  int price = 250;
  int qty = 3;
  int total = price * qty;
  double discount = 0.1;
  double discountAmount = total * discount;
  double realDiscount = total - discountAmount;
  print("Total : $total, After discount $realDiscount");

  int product = 10;
  int perRow = 4;
  int fullRows = product~/perRow;
  int leftOver = product % perRow;
  print("Full rows: $fullRows and Left over: $leftOver");
  print(product/perRow);
//The answer is double

  var count = 0;
  var line ="$count  ";
  count +=1;
  line += "$count  ";
  count++;
  line += "$count  ";
  count*=4;
  line += "$count  ";
  count--;
  line += "$count  ";
  count -= 2;
  line += "$count  ";
  print(line);


  bool emailFilled= true;
  bool passwordFilled = true;
  bool agreed = true;

  bool isEnabled = emailFilled && passwordFilled && agreed;
  print(isEnabled);

  bool warning = emailFilled && passwordFilled && !agreed;
  print(warning);


  final score = 80;
  String result = score>40 ? "Pass" : "Fail";
  print(result);

  String? nickname;
  print(nickname ?? "Hello, Guest");

  dynamic data = 42;
  print(data is String);
  print(data is int);

  if (data is int){
    data +=1;
    print(data);
  }

  String s = data as String;
  print(s);
}

//Unhandled exception:
// type 'int' is not a subtype of type 'String' in type cast
// #0      main (file:///Users/user/Flutter-Mastery-6-Months/exercises/w01-d02.dart:56:19)
// #1      _delayEntrypointInvocation.<anonymous closure> (dart:isolate-patch/isolate_patch.dart:313:19)
// #2      _RawReceivePort._handleMessage (dart:isolate-patch/isolate_patch.dart:192:12)

//user@USERs-MacBook-Air Flutter-Mastery-6-Months % dart run exercises/w01-d02.dart
// 750
// 675.0
// Full rows: 5
// Left over: 0
// 2.5
// 5
// true
// false
// Pass
// Hello, Guest
// false
// true
// 43
// Unhandled exception:
// type 'int' is not a subtype of type 'String' in type cast
// #0      main (file:///Users/user/Flutter-Mastery-6-Months/exercises/w01-d02.dart:56:19)
// #1      _delayEntrypointInvocation.<anonymous closure> (dart:isolate-patch/isolate_patch.dart:313:19)
// #2      _RawReceivePort._handleMessage (dart:isolate-patch/isolate_patch.dart:192:12)