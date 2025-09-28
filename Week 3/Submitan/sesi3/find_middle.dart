T findMiddle<T>(List<T> items) {
  return items[items.length ~/ 2];
}

void main() {
  var numbers = [1, 2, 3, 4, 5];
  print(findMiddle(numbers)); //output 3

  var names = ['Alice', 'Bob', 'Charlie', 'David'];
  print(findMiddle(names));
}
