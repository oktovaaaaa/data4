mixin flyable{
  void fly(){
    print("Flying..");
  }
}

mixin Walkable{
  void walk(){
    print("Walking...");
  }
}

class Bird with flyable, Walkable{
  void chirp(){
    print("Chirp chirp");
  }
}

void main(){
  Bird bird = Bird();
  bird.fly();
  bird.walk();
  bird.chirp();
}