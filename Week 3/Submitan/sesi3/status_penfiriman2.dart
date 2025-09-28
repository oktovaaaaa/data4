// enum dengan anggota

enum StatusPengiriman{
  belumDikirim('Belum dikirim', 0),
  dalamPerjalanan('Sedang dalam perjalanan', 50),
  terkirim('Paket udah terkirim', 100),
  gagal('Pengiriman gagal', -1);

  // properti pada enum
  final String deskripsi;
  final int progress;

  // konstruktor enum
  const StatusPengiriman(this.deskripsi, this.progress);

  // methood pada enum
  void menampilkanStatus(){
    print('$deskripsi (Progress: $progress)');
  }

  }

  void main(){
// memilih status pengiriman tertentu 
StatusPengiriman statusSekarang = StatusPengiriman.dalamPerjalanan;

// mengakses properti enum
print('Status saat ini: ${statusSekarang.deskripsi}');
print('Progress saat ini: ${statusSekarang.progress}');

  // memanggil method enum
  statusSekarang.menampilkanStatus();

  // mengubah status ke terkirim
  statusSekarang = StatusPengiriman.terkirim;
  statusSekarang.menampilkanStatus();
  }