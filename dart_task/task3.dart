List<String> students = [];
Map<String, List<double>> grades = {};

void addStudent(String name) {
  students.add(name);
}

void addGrade(String student, double grade) {
  if (!grades.containsKey(student)) {
    grades[student] = [];
  }
  grades[student]!.add(grade);
}

double getAverage(String student) {
  if (!grades.containsKey(student) || grades[student]!.isEmpty) {
    return 0;
  }
  List<double> stGrades = grades[student]!;
  double sum = 0;
  for (double g in stGrades) {
    sum += g;
  }
  return sum / stGrades.length;
}

void main() {
  addStudent("Fady");
  addStudent("Tom");
  addStudent("Ali");

  print("\n--- Students ---");
  for (String s in students) {
    print(s);
  }

  addGrade("Fady", 85);
  addGrade("Fady", 90);
  addGrade("Tom", 75);
  addGrade("Ali", 88);

  print("\n--- Averages ---");
  for (String s in students) {
    double avg = getAverage(s);
    print("$s: $avg");
  }
}
