class Barang {
  int id;
  String nama;
  int jumlah;
  double harga;

  Barang(this.id, this.nama, this.jumlah, this.harga);

  double get totalHarga => jumlah * harga;

  @override
  String toString() {
    return 'ID: $id, Nama: $nama, Jumlah: $jumlah, Harga: $harga, Total: $totalHarga';
  }
}

class Inventaris {
  final List<Barang> _barangList = [];
  int _nextId = 1;

  void tambahBarang(String nama, int jumlah, double harga) {
    var barang = Barang(_nextId++, nama, jumlah, harga);
    _barangList.add(barang);
    print('Barang berhasil ditambahkan: $barang');
  }

  void hapusBarang(int id) {
    _barangList.removeWhere((barang) => barang.id == id);
    print('Barang dengan ID $id telah dihapus.');
  }

  void tampilkanBarang() {
    if (_barangList.isEmpty) {
      print('Tidak ada barang dalam inventaris.');
    } else {
      print('Daftar Barang dalam Inventaris:');
      for (var barang in _barangList) {
        print(barang);
      }
    }
  }

  void cariBarang(String nama) {
    var foundItems = _barangList.where(
      (barang) => barang.nama.toLowerCase().contains(nama.toLowerCase()),
    );
    if (foundItems.isEmpty) {
      print('Barang dengan nama $nama tidak ditemukan.');
    } else {
      print('Hasil Pencarian untuk nama "$nama":');
      for (var barang in foundItems) {
        print(barang);
      }
    }
  }

  double totalNilaiInventaris() {
    return _barangList.fold(0.0, (total, barang) => total + barang.totalHarga);
  }

  void updateBarang(int id, {String? nama, int? jumlah, double? harga}) {
    for (var barang in _barangList) {
      if (barang.id == id) {
        if (nama != null) barang.nama = nama;
        if (jumlah != null) barang.jumlah = jumlah;
        if (harga != null) barang.harga = harga;
        print('Barang dengan ID $id berhasil diperbarui: $barang');
        return;
      }
    }
    print('Barang dengan ID $id tidak ditemukan.');
  }

  void generateReport() {
    if (_barangList.isEmpty) {
      print('Inventaris kosong. Tidak ada laporan.');
      return;
    }

    int totalItem = _barangList.fold(0, (sum, barang) => sum + barang.jumlah);
    double totalNilai = totalNilaiInventaris();

    print('=========== Laporan Inventaris ===========');
    print('Total jenis barang: ${_barangList.length}');
    print('Total jumlah item: $totalItem');
    print('Total nilai inventaris: Rp$totalNilai');
    print('==========================================');
  }
}

void main() {
  var inventaris = Inventaris();

  inventaris.tambahBarang('Laptop', 5, 15000000);
  inventaris.tambahBarang('Mouse', 10, 200000);
  inventaris.tambahBarang('Keyboard', 7, 500000);

  inventaris.tampilkanBarang();

  inventaris.cariBarang('Mouse');

  inventaris.hapusBarang(2);

  inventaris.tampilkanBarang();

  inventaris.updateBarang(1, jumlah: 10, harga: 14500000);

  inventaris.generateReport();
}
