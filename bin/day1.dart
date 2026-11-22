import 'package:day1/day1.dart' as day1;

void main() {
  int rollno = 22;
  String name = "Ashiwn";
  double marks = 77.6;
  bool passExam = true ?? "Passed" : "Failed" ;

  print("Ok so $name is $rollno and has scored $marks marks in english subject and have $passExam ");
}

