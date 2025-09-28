import 'package:flutter/material.dart';

  // NAMA : OKTOVA YOGA PRADITIA SAMOSIR
  // NIM : 423424001
  

class InstagramConnectSwitch extends StatefulWidget {
  @override

  _InstagramConnectSwitchState createState() => _InstagramConnectSwitchState();
}

class _InstagramConnectSwitchState extends State<InstagramConnectSwitch> {

  bool isOn = false; 

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('Connect Instagram'),
        const SizedBox(width: 8),
        Switch(

          value: isOn,
          

          onChanged: (bool val) {

            setState(() {
              isOn = val; 
            });
          },
        ),
      ],
    );
  }
}