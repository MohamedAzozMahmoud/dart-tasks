void registerStudent(Set<String> roster, String name) {
  roster.add(name);
}

void outputStudentList(Set<String> studentData) {
  if (studentData.length == 0) return;
  print(studentData.first);
  studentData.remove(studentData.first);
  outputStudentList(studentData);
}

void assignCourse(Map<String, dynamic> dataStore, String identifier, String subject, var score) {
  if (!dataStore.containsKey(identifier)) {
    dataStore[identifier] = <String, dynamic>{};
  }
  dataStore[identifier][subject] = score;
}

double calculateMeanScore(Map<String, dynamic> dataStore, String identifier) {
  if (!dataStore.containsKey(identifier)) return 0;
  double total = 0;
  Map<String, dynamic> scores = dataStore[identifier];
  int count = scores.length;
  for (var entry in scores.entries) {
    total += entry.value;
  }
  return total / count;
}

void main() {
  {
    // Part1
    Set<String> roster = {"Ali", "Abdullah"};
    registerStudent(roster, "abdo");
    outputStudentList(roster);

    roster.forEach((name) {
      print(name);
    });

    Set<String> additionalStudents = {"Ahmad", "Amir"};
    Set<String> combinedList = {...roster, ...additionalStudents};
    combinedList.forEach((name) {
      print(name);
    });
  }

  {
    // part2
    Map<String, dynamic> studentRecords = {
      "Ahmed": {"math": 99, "programming": 80}
    };

    assignCourse(studentRecords, "ali", "math", 90);
    assignCourse(studentRecords, "ali", "programming", 90);
    for (var record in studentRecords.entries) {
      print(record.key);
      for (var details in record.value.entries) {
        print("   ${details.key}  :  ${details.value}");
      }
    }
    print(calculateMeanScore(studentRecords, "ali"));
  }
}