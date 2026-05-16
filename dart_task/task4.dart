class Person {
  String name;
  int age;

  Person(this.name, this.age);

  void info() {
    print("Name: $name, Age: $age");
  }
}

class Employee extends Person {
  double salary;

  Employee(String name, int age, this.salary) : super(name, age);

  void showSalary() {
    print("Salary: $salary");
  }
}

class Developer extends Employee {
  String language;

  Developer(String name, int age, double salary, this.language)
    : super(name, age, salary);

  void code() {
    print("Coding in $language");
  }
}

void main() {
  Developer dev = Developer("Fady", 21, 16000, "Dart");
  dev.info();
  dev.showSalary();
  dev.code();
}
