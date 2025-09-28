import 'employee.dart';
import 'notebook.dart';


void main(){

  Employee emp = Employee();
  emp.setId(2);
  emp.setName('Natasha');

  Notebook notebook = Notebook('HP', 2000000);
  print('notenook name: ${notebook.name}');

  notebook.price = 50000;

  print('notebook price: ${notebook.price}');
}