import 'dart:io';

int fetchStudentCount() {
  int? count;
  while (true) {
    count = int.tryParse(stdin.readLineSync() ?? "");
    if (count == null || count < 0) {
      print("enter A valid number");
    } else {
      break;
    }
  }
  return count;
}

void main() {
  print("Enter Number of Students");
  int totalStudents = fetchStudentCount();

  List<String?> studentNames = [];
  List<List<double>> gradesList = [];

  for (int sIdx = 0; sIdx < totalStudents; sIdx++) {
    print('Enter name of student ${sIdx + 1}');
    String? name = stdin.readLineSync();
   if (name != null && name.isNotEmpty) {
     studentNames.add(name);
   }
  }

  for (int sIdx = 0; sIdx < totalStudents; sIdx++) {
    print("--- Student: ${studentNames[sIdx]} ----");
    print("Enter number of subjects");
    int subjectCount = int.tryParse(stdin.readLineSync() ?? "") ?? 0;
    

    List<double> currentGrades = []; 
    
    print("Enter your subjects grades");
    for (int subIdx = 0; subIdx < subjectCount; subIdx++) {
      double val = double.tryParse(stdin.readLineSync() ?? "") ?? 0.0;
      currentGrades.add(val);
    }
    gradesList.add(currentGrades);
  }


  for (int sIdx = 0; sIdx < totalStudents; sIdx++) {
    print('Student Name: ${studentNames[sIdx]}');
    double totalScore = 0;
    
    for (int subIdx = 0; subIdx < gradesList[sIdx].length; subIdx++) {
      totalScore += gradesList[sIdx][subIdx];
    }

    if (gradesList[sIdx].length != 0) {
      print("His average is ${totalScore / gradesList[sIdx].length}");
    } else {
      print("No grades entered");
    }
    print('--------------------');
  }
}