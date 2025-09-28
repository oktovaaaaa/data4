class Mobilephone {
  String? name;
  String? color;
  int? price;

  Mobilephone(this.name, this.color, this.price);

  Mobilephone.nokia(this.color, this.price){
    name = 'Nokia';

  }

  void display(){
    print('Mobile phone name: $name');
    print('Mobile color: $color');
    print('Mobile price: $price');
  }
}

void main(){
  final mobile1 = Mobilephone('samsung', 'grey', 10000000);
  mobile1.display();

  final MobileNokia = Mobilephone.nokia('White',40000);
  MobileNokia.display();
}