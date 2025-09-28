class Vehicle {
  void start() {
    print("Vehicle is starting");
  }

  void stop() {
    print("Vehicle is stopping");
  }
}

class Car implements Vehicle {
  @override
  void start() {
    print("Car is starting");
  }

  @override  
  void stop(){
    print("Car is stopping");
  }
}

void main(){
  Car myCar = Car();
  myCar.start();
  myCar.stop();
  }
