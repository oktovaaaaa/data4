// mendefenisikan abstract class

abstract class Hewan{
  //abstract method, tidak memiliki implementasi
  void suara();

  // concrete method, memiliki implementasi
  void bernafas(){
    print('Hewan yang bernafas.');
  }
}

// class kucing mengimplementasikan abstract class hewan
class Kucing extends Hewan{
  // mengimplementasikan abstract method dari abstract class
  @override
  void suara(){
    print("Kucing mengeong");
  }
}

// class anjing mengimplementasikan absttract class hewan
class Anjing extends Hewan{
  @override
  void suara(){
    print("Anjing menggongong");
  }
}

void main(){
  // instance dari kucing dan anjing
  var kucing = Kucing();
  var anjing = Anjing();

  // memanggil method
  kucing.suara(); // ooutput  kucing mengeong
  kucing.bernafas(); // output: hewan yg beranafas

  anjing.suara();
  anjing.bernafas();
}