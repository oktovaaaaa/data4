class NumberBox<T extends num> {
  T? _number;

  void setNumber(T  number){
    _number = number;
  }

  T? getNumber(){
    return _number;
  }
}

void main(){
  var intBox = NumberBox<int>();
  intBox.setNumber(100);
  print(intBox.getNumber());

  var doubleBox = NumberBox<double>();
  doubleBox.setNumber(50.0);
  print(doubleBox.getNumber());
}