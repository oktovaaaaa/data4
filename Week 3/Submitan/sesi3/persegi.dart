class Persegi{
  static int jumlahPersegi = 0;

  double sisi;

  Persegi(this.sisi){
    //stiap objek baru dibuat
    jumlahPersegi++;
  }

  // method static
  static void tampilkanJumlahPersegi(){
    print('Jumlah persegi yang dibuat: $jumlahPersegi');
  }

  double hitungLuas(){
    return sisi * sisi;
  }
}

void main(){
  // akses anggota static tanpa membuat instance dari kelas
  print('Sebelum membuat objek: ${Persegi.jumlahPersegi}');


  Persegi p1 = Persegi(5);
  Persegi p2 = Persegi(10);

  print('Setelah membuat objek: ${Persegi.jumlahPersegi}');

  // akses method static
  Persegi.tampilkanJumlahPersegi();

  // akses method non static harus melalui objek
  print('Luas persegi p1: ${p1.hitungLuas()}');
  print('Luas persegi p2: ${p2.hitungLuas()}');
}