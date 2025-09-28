class Person{
  String? name;
  int? age;
  String? address;

  Person(this.name, this.age, this.address);
}

void main(){
  Person person = Person('James', 19, 'Siantar');
  print('Name: ${person.name}');
  print('Age: ${person.age}');
  print('Address: ${person.address}');
}

