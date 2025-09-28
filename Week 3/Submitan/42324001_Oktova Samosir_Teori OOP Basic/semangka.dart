class Semangka {
  final String? jenis;
  final double? berat;
  final String? namaPetani;

  Semangka.panen({
    this.jenis,
    this.berat,
    this.namaPetani,
  });

  Semangka.hargaSpesial(this.namaPetani, {this.jenis})
      : berat = 10.0;

  const Semangka({
    this.jenis,
    this.berat,
    this.namaPetani,
  });

  void tampilkanInfo() {
    print('Jenis: ${jenis ?? "blom diketahui"}');
    print('Berat: ${berat ?? "blom diketahui"} kg');
    print('Nama Petani: ${namaPetani ?? "blom diketahui"}');
  }
}

void main() {
  print('--- menggunakan konstruktor Bernama panen ---');
  final semangkaPanenA = Semangka.panen(
    jenis: 'Merah matang',
    berat: 7.5,
  );
  semangkaPanenA.tampilkanInfo();
  print('');

  print('--- menggunakan konstruktor Bernama hargaSpesial ---');
  final semangkaPromo = Semangka.hargaSpesial(null, jenis: 'besarrrrr');
  semangkaPromo.tampilkanInfo();
  print('');

  print('--- menggunakan konstruktor Konstan ---');
  const semangkaKonstanA = Semangka(
    jenis: 'Merah matang',
    berat: 7.5,
  );
  const semangkaKonstanB = Semangka(
    jenis: 'Merah matang',
    berat: 7.5,
  );

  print('Apakah kedua objek konstan sama? ${semangkaKonstanA == semangkaKonstanB}');
}
