Future<void> fetchData2() async {
  await Future.delayed(Duration(seconds:2));
  print('Data berhasil  diambil');
}

Stream<String> getMessages() async* {
  await Future.delayed(Duration(seconds: 1));
  yield 'Pesan 1';
  
  await Future.delayed(Duration(seconds: 1));
  yield 'Pesan 2';

  await Future.delayed(Duration(seconds: 1));
  yield 'Pesan 3';
}

void main() async{
  print('Mulai pengambilan data..');
  await fetchData2();

  print('Mulai stream pesan..');
  await for (var message in getMessages()){
    print(message);
  }
  print('Selesai semua operasi');
}