
import 'dart:math';

void main() {
  /*Write a Dart program that :
Generates a random degree from 0 to 100.
Prints the degree .
Converts the degree into a grade using switch or 
nested if statements.*/
  int x = Random().nextInt(101);
  print(x);
  String? grade;
  if (x <= 100 && x >= 95) {
    grade = 'A+';
  } else if (x <= 94 && x >= 90) {
    grade = 'A-';
  } else if (x <= 89 && x >= 85) {
    grade = 'B+';
  } else if (x <= 84 && x >= 80) {
    grade = 'B-';
  } else if (x <= 79 && x >= 75) {
    grade = 'C+';
  } else if (x <= 74 && x >= 70) {
    grade = 'C-';
  } else if (x <= 69 && x >= 65) {
    grade = 'D+';
  } else if (x <= 64 && x >= 60) {
    grade = 'D-';
  } else if (x < 60) {
    grade = 'F';
  }
print(grade);
}