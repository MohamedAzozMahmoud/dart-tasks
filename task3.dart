import "dart:io";

class Individual {
  String fullName = "";
  int _yearsOld = 0;
  static String collegeName = "Sohag University";

  Individual(this.fullName);

  int get age => _yearsOld;
  set age(int value) {
    this._yearsOld = value;
  }
}

class StaffMember extends Individual {
  int _earnings = 0;

  StaffMember(String name) : super(name);

  set salary(int value) {
    this._earnings = value;
  }

  int get salary => _earnings;

  void displayDetails() {
    print("Name:$fullName | Age:$age | Salary:$_earnings");
  }
}

abstract class Expertise {
  void programming();
  void communication();
}

class SoftwareEngineer extends StaffMember implements Expertise {
  String fieldOfStudy;

  SoftwareEngineer(String name, this.fieldOfStudy) : super(name);

  @override
  void programming() {
    print("Task:Writing and debugging code.");
  }

  @override
  void communication() {
    print("Task:Presenting technical solutions to the team.");
  }

  @override
  void displayDetails() {
    super.displayDetails();
    print("Specialization:${this.fieldOfStudy}");
  }
}

void main() {
  var eng = SoftwareEngineer("Ali Nasser", "Software Engineer");
  eng.age = 23;
  eng.salary = 300000;

  eng.displayDetails();
  eng.programming();
  eng.communication();
  
  print("Education:${Individual.collegeName}");
}