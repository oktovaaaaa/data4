// defenisi interface sebagai class biasa 
class Kendaraan{
  // method yang harus di implementasikan oleh calss
  void maju(){
    // todo implementasi maju
  }
    void mundur(){

  }
}

// class mobil yang mengimpplementasikan interfface kendaraan
class Mobil implements Kendaraan{
  @override
  void maju(){
    print('Mobil bergerak maju');
  }

  @override
  void mundur(){
    print("Mobil bergerak mundur");
  }
}


// class sepeda yang mengimplementasikan interface
class Sepeda implements Kendaraan{
  @override  
  void maju(){
    print("Sepeda bergerak maju.");
  }
  
  void mundur(){
    print("Sepeda bergerak mundur.");
  }

}

void main(){
  // membuat instance dari mobil dan sepeda 
  Kendaraan mobil = Mobil();
  Kendaraan sepeda = Sepeda();

  // memanggil method
  mobil.maju();
  mobil.mundur();

  sepeda.maju();
  sepeda.mundur();
}