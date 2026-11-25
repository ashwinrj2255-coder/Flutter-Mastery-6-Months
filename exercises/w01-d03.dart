// Week 1, Day 3: control flow. Type your own solutions here.
// Tasks: lessons/w01-d03-control-flow.md (Exercises). Run: dart run exercises/w01-d03.dart
void main() {
  int cartTotal = 350;
  if(cartTotal < 200){
    print("Delivery fee: 50");
  }
  else if(cartTotal <500){
    print("Delivery fee: 20");
  }
  else {
    print("Delivery fee: 0");
  }

  //with 350
  // Delivery fee: 20
  //with 150
  //Delivery fee: 50
//with 600
// Delivery fee: 0

  var status = 'shipped';
  switch(status){
    case "placed":
      print("Order placed");
    case "packed":
      print("Packed");
    case "shipped":
      print("On the way");
    case "delivered":
      print("Delivered");
    default:
      print("Unknown status");
  }
  //the result for normal run
  //On the way
// the resulrt for cancelled is Unknown status

  var label = switch(status){
    "placed" => "Order placed",
    "packed" => "Packed",
    "shipped" => "On the way",
    "delivered" => "Delivered",
  _       => "Unknown status",
  };
  print("Status: $label");

  //The type 'String' isn't exhaustively matched by the switch cases since it doesn't match the pattern 'String()'. Try adding a wildcard pattern or cases that match 'String()'.

  final number = 5;
  for(var i=1;i<6;i++){
    print("$number x $i = ${number * i}");
  }

  //5 x 1 = 5
  // 5 x 2 = 10
  // 5 x 3 = 15
  // 5 x 4 = 20
  // 5 x 5 = 25

 var prices = [120,0,80,0,300];
  var total =0;
  for ( var price in prices){
    if (price == 0) {
      continue;
    }
      total += price;
  }
  print("Total: $total");
//Total: 500

  var names = ['Asha', 'Ravi', 'Meena', 'John'];
  for (var name in names){

    if (name == "Meena"){
      print("Found: $name");
      break;
    }
    else{
      print("Checked: $name");
    }
  }
  //Checked: Asha
  // Checked: Ravi
  // Checked: Meena

  //break saved the list from doing futher execution inside for loop

  var seconds = 3;
  while (seconds > 0){
    print(seconds);
    seconds -=1;
  }
  print("Resend OTP");

  var attempts = 0;
  var loggedIn = false;

  do{
    attempts +=1;
    print("Attempt $attempts");
    if(attempts == 5) {
      loggedIn = true;
    }
  }
  while(!loggedIn && attempts < 3);
    if(loggedIn){
      print("Logged in after $attempts attempts");
    }
    else{
      print("Locked out");
    }

    //Attempt 1
  // Attempt 2
  // Attempt 3
  // Locked out

}
