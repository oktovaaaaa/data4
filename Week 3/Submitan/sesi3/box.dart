class Box<T>{
  T? _content;

  void put(T content){
    _content = content;
  }

  T? get(){
    return _content;
  }
}

void main(){
  //Menggunakan box dngn tipe int
  var intBox = Box<int>();
  intBox.put(123);
  print(intBox.get());


// menggunakan box dengan tipe string
var stringBox = Box<String>();
stringBox.put('Hello, Dart!');
print(stringBox.get());
}