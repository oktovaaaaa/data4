class Book {
  final String name;
  final String author;

  const Book({
    required this.name,
    required this.author,
  });
}

void main(){
  final book = Book(name: 'Cara menjadi sukses di bidang IT di usia muda', author: 'Oktova Samosir');
  print('book name: ${book.name} author: ${book.author}');
}