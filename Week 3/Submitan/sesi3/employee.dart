class Employee{
  int? _id;
  String? _name;

  int getId(){
    return _id!;
  }

  void setId(int id){
    this._id = id;
  }
  String getName(){
    return _name!;
  }

  void setName(String name){
    this._name = name;
  }
}

void main(){
  Employee emp = Employee();
  emp.setId(2);
  emp.setName('Anon');

  print('id: ${emp.getId()}');
  print('name: ${emp.getName()}');
}