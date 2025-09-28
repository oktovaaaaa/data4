Future<String> fetchData(){
  return Future.delayed(Duration(seconds: 2), (){
    return 'Data berhasil diambil';
  });
}

void main(){
  print('Mulai pengambilan data..');
  fetchData().then((data){
    print(data);
  }).catchError((eror){
    print('Terjadi kesalahan $eror');
  }).whenComplete((){
    print('Pengambilan data selesai.');
  });

  print('Kode ini tetap berjalan saat menunggu  data..0');
}