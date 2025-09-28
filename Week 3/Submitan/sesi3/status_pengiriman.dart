enum StatusPengiriman { belumDikirim, dalamPerjalanan, terkirim, gagal}

void cetakStatusPengiriman(StatusPengiriman status){
  switch (status){
    case StatusPengiriman.belumDikirim:
    print('Paket belum dikirim');
    break;
    case StatusPengiriman.dalamPerjalanan:
    print('Paket sedang dalam perjalanan');
    break;
    case StatusPengiriman.terkirim:
    print('Paket anda terkirim');
    case StatusPengiriman.gagal:
    print('Pengiriman paket gagal.');
    break;
  }
}


void main(){

  // memilih status pengiriman tertentu 
  StatusPengiriman statusSekarang = StatusPengiriman.dalamPerjalanan;

  // mengecek status pengiriman 
  cetakStatusPengiriman(statusSekarang);

  // megubah status ke terkirim
  statusSekarang = StatusPengiriman.terkirim;
  cetakStatusPengiriman(statusSekarang);

  // menampilkan semua nilai enum 
  for ( var status in StatusPengiriman.values){
    print(status);
  }

}