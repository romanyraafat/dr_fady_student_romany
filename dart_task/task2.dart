import 'dart:io';

void main() {
  List<String> names = [];
  List<List<double>> grades = [];

  // Input students and grades
  stdout.write("How many students? ");
  int n = int.parse(stdin.readLineSync() ?? "0");

  for (int i = 0; i < n; i++) {
    stdout.write("Student ${i + 1} name: ");
    names.add(stdin.readLineSync() ?? "");

    stdout.write("How many grades? ");
    int numGrades = int.parse(stdin.readLineSync() ?? "0");
    List<double> studentGrades = [];

    for (int j = 0; j < numGrades; j++) {
      stdout.write("Grade ${j + 1}: ");
      studentGrades.add(double.parse(stdin.readLineSync() ?? "0"));
    }
    grades.add(studentGrades);
  }

  // Menu
  while (true) {
    print("\n1. Show Results  2. Search  3. Exit");
    stdout.write("Choose: ");
    String choice = stdin.readLineSync() ?? "";

    if (choice == "1") {
      showResults(names, grades);
    } else if (choice == "2") {
      search(names, grades);
    } else if (choice == "3") {
      break;
    }
  }
}

void showResults(List<String> names, List<List<double>> grades) {
  print("\n--- Results ---");
  for (int i = 0; i < names.length; i++) {
    double avg = getAverage(grades[i]);
    print("${names[i]}: $avg");
  }
}

void search(List<String> names, List<List<double>> grades) {
  stdout.write("Student name: ");
  String search = stdin.readLineSync() ?? "";

  for (int i = 0; i < names.length; i++) {
    if (names[i].toLowerCase() == search.toLowerCase()) {
      double avg = getAverage(grades[i]);
      print("${names[i]} average: $avg");
      return;
    }
  }
  print("Not found");
}

double getAverage(List<double> nums) {
  double sum = 0;
  for (double n in nums) {
    sum += n;
  }
  return sum / nums.length;
}
