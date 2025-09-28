abstract class KeyValuePair<K, V>{
  K getKey();
  V getValue();
}

class StringIntPair implements KeyValuePair<String, int>{
  final String key;
  final int value;

  StringIntPair(this.key, this.value);

  @override  
  String getKey() => key;

  @override  
  int getValue() => value;
}

void main(){
  var pair = StringIntPair('Age', 30);
  print('Key: ${pair.getKey()}, value: ${pair.getValue()}');
}