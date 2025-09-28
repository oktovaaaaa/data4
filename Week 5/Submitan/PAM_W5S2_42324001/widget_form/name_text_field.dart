import 'package:flutter/material.dart';

  // NAMA : OKTOVA YOGA PRADITIA SAMOSIR
  // NIM : 423424001
  
class NameTextField extends StatefulWidget {
  @override
  _NameTextFieldState createState() => _NameTextFieldState();
}

class _NameTextFieldState extends State<NameTextField> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      maxLength: 20, 
      decoration: InputDecoration(
        labelText: 'Name',

        border: UnderlineInputBorder(
          borderSide: BorderSide(
            color: Colors.blueGrey,
          ),
        ),
        focusedBorder: UnderlineInputBorder(
          borderSide: BorderSide(
            color: Colors.blueGrey,
          ),
        ),
      ),
      onChanged: (text) {
        print('Text changed: $text'); 
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}