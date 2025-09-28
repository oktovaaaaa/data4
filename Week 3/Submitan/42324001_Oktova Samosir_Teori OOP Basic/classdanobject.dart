class Rumah {  // utk mndafenisikan class rumah
  String nama ;
  String alamat;
  int jumlahKamar;

//constructor utk properti 
Rumah(this.nama, this.alamat, this.jumlahKamar);

// method utk isi atau detail
void display(){
  print("Nama rumah: $nama");
  print("Alamat rumah: $alamat");
  print("Jumlah kamar: $jumlahKamar");
}

// method tambahan, utk menentukan rumah 
void detailRumah(){
  if (jumlahKamar >=5){
    print("rumh mu bueeesarrr");
  } else {
    print("rumah kok kek kandang");
  }
}
} 

// main utk jlankan program
void main() {
  // object pertama
  var rumahSaya = Rumah("Rumah Okto", "PIK 2No. 1", 5);

  // manggil method display()
  rumahSaya.display();
  
  // mgngill method tambahan
  rumahSaya.detailRumah();

  print("\n--------------------\n");
  
  // buat objek kedua dengan data yang berbeda
  var rumahTeman = Rumah("Rumah popo", "Jl. Bypass No. 10", 2);

  // Memanggil method display utk objek kedua
  rumahTeman.display();
  
  // manggil method utk objek kedua
  rumahTeman.detailRumah();
}
