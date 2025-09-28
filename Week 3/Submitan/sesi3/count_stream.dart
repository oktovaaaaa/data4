Stream<int> countStream(int max) async*{
  for (int i = 1; i <= max; i++){
    await Future.delayed(Duration(seconds: 1));
    yield i; // mengambil nilai berikutnya dalam streeam
  }
}

void main() async {
  print('Mulai menghitung');

  await for (int value in countStream(5)){
    print('Nilai: $value');
  }

  print('Selesai menghitung');
}