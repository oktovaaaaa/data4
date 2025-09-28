class Student{
  String? name;
  int? age;
  int? rolNumber;

  Student(String name, int age, int rolNumber){
    print('Constructor call');
    this.name = name;
    this.age = age;
    this.rolNumber = rolNumber;
  }
}

void main(){
  Student student = Student('Joni', 21, 14);
print('Name: ${student.name}');
print('Age: ${student.age}');
print('Roll Number: ${student.rolNumber}');
}

