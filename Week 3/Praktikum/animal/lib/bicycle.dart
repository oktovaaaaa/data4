// class Bicycle{
//   String? color;
//   int? size;
//   int? currentSpeed;

//   void changeGear(int newValue){
//     currentSpeed = newValue;
//   }

//   void display(){
//     print('Color: $color');
//     print('Size: $size');
//     print('Current Speed: $currentSpeed');
//   }
// }

// void main(){
//   Bicycle bicycle = Bicycle();
//   bicycle.color = 'Kuning';
//   bicycle.size = 24;
//   bicycle.currentSpeed = 0;

//   bicycle.display();
//   bicycle.changeGear(3);
//   bicycle.display();
// }

import 'dart:ffi';

class Bicycle{
  String? color;
  int? size;
  int? currentSpeed;
  Bicycle(){
    print('this is a default constructor');
    color = 'Red';
    size = 32;
    currentSpeed = 5;

  }

  void display(){
    print('Color: $color');
    print('Size: $size');
    print('Current Speed: $currentSpeed');
  }
}

void main(){
  Bicycle bicycle = Bicycle();

  bicycle.display();
  
}