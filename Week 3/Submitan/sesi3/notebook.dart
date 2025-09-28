class Notebook{
  String? _name;
  int? _prize;

  Notebook(this._name, this._prize);

  String get name => _name!;

  int get price => _prize!;

  set name(String name) => _name = name;
  set price(int price) => _prize = price;
}