late String city;

void main(){
  String name = "Ashwin";
  int age = 22;
  double height = 172.3;

  print("Name: $name, Age: $age, Height: $height");


  String? nickname ;
  print(nickname ?? "Nickname: none");

  final gift = "Lotus";
  const pi = 3.14;

  //gift = "rose";
  //pi = 7.78;

  //Error: Can't assign to the final variable 'gift' Error: Can't assign to the const variable 'pi'

  print(gift);
  print(pi);

  String? s = 'hello';
  print(s?.length);
  print(s?.toUpperCase());

  city = "kochi";
  //Unhandled exception:
  // LateInitializationError: Field 'city' has not been initialized.
  // #0      city (file:///Users/user/Flutter-Mastery-6-Months/exercises/w01-d01.dart)
  print(city);


}