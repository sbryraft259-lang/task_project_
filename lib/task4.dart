void main() {
  // Create object from Developer
  Developer dev = Developer("Ahmed", 25, 8000);

  // Print university name (static)
  print("University: ${Person.universityName}");

  // Call functions
  dev.showInfo();
  dev.programming();
  dev.communication();
}

// =========================
// 1. Class Person
// =========================
class Person {
  String name;
  int _age;

  // static variable
  static String universityName = "Sohag University";

  // constructor
  Person(this.name, this._age);

  // getter
  int get age => _age;

  // setter
  set age(int value) {
    if (value > 0) {
      _age = value;
    }
  }
}

// =========================
// 2. Class Employee
// =========================
class Employee extends Person {
  int salary;

  // super constructor
  Employee(String name, int age, this.salary) : super(name, age);

  // function to print info
  void showInfo() {
    print("Name: $name");
    print("Age: $age");
    print("Salary: $salary");
  }
}

// =========================
// 3. Abstract Class Skills
// =========================
abstract class Skills {
  void programming();
  void communication();
}

// =========================
// 4. Class Developer
// =========================
class Developer extends Employee implements Skills {
  // constructor using this
  Developer(String name, int age, int salary) : super(name, age, salary);

  // override methods
  @override
  void programming() {
    print("Programming skill: Dart developer");
  }

  @override
  void communication() {
    print("Communication skill: Good team communication");
  }
}
