
// Week 1 review: grade book (mini program)
// Run: dart run exercises/w01-d07.dart
// Rule: type the code yourself, run it, copy the real output into a comment.

void main() {
  var grades = {'Ann': 80, 'Raj': 45, 'Meena': 92};

  // Job 1: print each student and mark, one per line
  for (var s in grades.entries) {
    print("${s.key}: ${s.value}");
  }

  // Job 2: calculate total marks
  print("Total: ${grades.values.fold(0, (sum, s) => sum + s)}");

  // Job 3: check a student who doesn't exist
  var name = 'Sam';
  print("$name: ${grades[name] ?? 0}");

  // Job 4: print each student's pass/fail result
  for (var e in grades.entries) {
    print("${e.key}: ${result(e.value)}");
  }
}

// Function outside main
String result(int mark) {
  if (mark >= 40) {
    return "Pass";
  }
  return "Fail";
}
