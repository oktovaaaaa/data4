class Animal {
  String? name;
  int? numberOfLegs;
  int? age;

  void display(){
    print('Animal Name: $name');
    print('Number of legs: $numberOfLegs');
    print('Age: $age');
  }
}

  void main() {
    Animal kambing = Animal();
    kambing.name = 'Kambing Etawa';
    kambing.numberOfLegs = 4;
    kambing.age = 5;

    kambing.display();
  }


