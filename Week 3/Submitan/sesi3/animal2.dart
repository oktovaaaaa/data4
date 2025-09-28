class Animal{
  final String name;

  // private cinstructor
Animal._internal(this.name);

  factory Animal(String name){
    if (name == "Dog"){
      return Animal._internal('Dog');
    } else if (name == 'Cat'){
      return Animal._internal('Cat');
    } else {
      return Animal._internal('Unknow');
    }
  }

  void speak(){
    print('This animal is a $name.');
  }
}

void main(){
  Animal dog = Animal('Dog');
  dog.speak();
  Animal cat = Animal('Cat');
  cat.speak();

  Animal Unknow = Animal('Horse');
  Unknow.speak();
}