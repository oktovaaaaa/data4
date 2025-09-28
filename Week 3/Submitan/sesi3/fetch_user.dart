Future<String> fetchUserOrder() async {
  // simulasi delay jaringan
  await Future.delayed(Duration(seconds: 2));
  return 'Kopi';
}

Future<void> main() async {
  print('Mulai pengambilan pesanan..');

  try {
    String order = await fetchUserOrder();
    print('Pesan diterima: $order');
  } catch (e) {
    print('Terjadi kesalahan: $e');
  }
  print('Pengambilan pesanan selesai');
}
