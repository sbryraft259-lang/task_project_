import 'dart:io';

void main() {
  List<String> studentNames = [];
  List<List<double>> studentGrades = [];

  // Ask for number of students
  int numberOfStudents = 0;

  while (true) {
    try {
      stdout.write("Enter number of students: ");
      numberOfStudents = int.parse(stdin.readLineSync()!);
      if (numberOfStudents <= 0) {
        print("Please enter a number greater than 0.");
        continue;
      }
      break;
    } catch (e) {
      print("Invalid input. Please enter a valid number.");
    }
  }

  // Collect students data
  for (int i = 0; i < numberOfStudents; i++) {
    stdout.write("Enter student name: ");
    String name = stdin.readLineSync()!;
    studentNames.add(name);

    int subjects = 0;

    while (true) {
      try {
        stdout.write("Enter number of subjects for $name: ");
        subjects = int.parse(stdin.readLineSync()!);
        if (subjects <= 0) {
          print("Subjects must be greater than 0.");
          continue;
        }
        break;
      } catch (e) {
        print("Invalid number. Try again.");
      }
    }

    List<double> grades = [];

    for (int j = 0; j < subjects; j++) {
      while (true) {
        try {
          stdout.write("Enter grade for subject ${j + 1}: ");
          double grade = double.parse(stdin.readLineSync()!);
          grades.add(grade);
          break;
        } catch (e) {
          print("Invalid grade. Enter a valid number.");
        }
      }
    }

    studentGrades.add(grades);
  }

  // Infinite menu loop
  while (true) {
    print("\n===== MENU =====");
    print("1. Show All Results");
    print("2. Search Student");
    print("3. Exit");

    stdout.write("Choose option: ");
    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        print("\n--- All Results ---");

        for (int i = 0; i < studentNames.length; i++) {
          List<double> grades = studentGrades[i];
          double sum = grades.reduce((a, b) => a + b);
          double avg = sum / grades.length;

          String letter;
          if (avg >= 90) {
            letter = 'A';
          } else if (avg >= 80) {
            letter = 'B';
          } else if (avg >= 70) {
            letter = 'C';
          } else {
            letter = 'F';
          }

          print(
              "${studentNames[i].toUpperCase()} - Average: ${avg.toStringAsFixed(2)} - Grade: $letter");
        }
        break;

      case '2':
        stdout.write("Enter student name to search: ");
        String searchName = stdin.readLineSync()!;

        int index = studentNames.indexWhere(
            (name) => name.toLowerCase() == searchName.toLowerCase());

        if (index == -1) {
          print("Student not found.");
        } else {
          List<double> grades = studentGrades[index];
          double sum = grades.reduce((a, b) => a + b);
          double avg = sum / grades.length;

          print(
              "Average grade of $searchName: ${avg.round()}");
        }
        break;

      case '3':
        print("Program terminated.");
        return;

      default:
        print("Invalid choice. Please select 1, 2, or 3.");
    }
  }
}