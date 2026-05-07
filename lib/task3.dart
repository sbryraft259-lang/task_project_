void main() {
  // =========================
  // Part 1: Student Names
  // =========================

  Set<String> students = {"Ahmed", "Ali", "Sara"};

  // addStudent
  void addStudent(String name) {
    students.add(name);
  }

  // recursive print
  void printStudentsRecursive(List<String> list, int index) {
    if (index >= list.length) return;

    print(list[index]);
    printStudentsRecursive(list, index + 1);
  }

  // lambda print
  void printWithLambda() {
    students.forEach((s) => print(s));
  }

  // spread operator
  Set<String> newStudents = {"Mona", "Omar"};
  Set<String> mergedStudents = {...students, ...newStudents};

  // =========================
  // Part 2: Student Courses
  // =========================

  Map<String, List<int>> studentCourses = {};

  // addCourse
  void addCourse(String student, String course, [int grade = 0]) {
    studentCourses.putIfAbsent(student, () => []);
    studentCourses[student]!.add(grade);
  }

  // averageGrade
  double averageGrade(String student) {
    var grades = studentCourses[student];

    if (grades == null || grades.isEmpty) return 0;

    int sum = grades.reduce((a, b) => a + b); // lambda

    return sum / grades.length;
  }

  // =========================
  // Testing
  // =========================

  addStudent("Khaled");

  print("Recursive Print:");
  printStudentsRecursive(students.toList(), 0);

  print("\nLambda Print:");
  printWithLambda();

  print("\nMerged Students:");
  print(mergedStudents);

  // Courses
  addCourse("Ahmed", "Math", 90);
  addCourse("Ahmed", "Science", 80);
  addCourse("Ahmed", "English"); // default = 0
  addCourse("Sara", "Math", 100);

  print("\nAverage Grades:");
  print("Ahmed Avg: ${averageGrade("Ahmed")}");
  print("Sara Avg: ${averageGrade("Sara")}");
}
