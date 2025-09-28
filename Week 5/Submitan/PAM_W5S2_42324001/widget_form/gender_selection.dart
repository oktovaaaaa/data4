import 'package:flutter/material.dart';

  // NAMA : OKTOVA YOGA PRADITIA SAMOSIR
  // NIM : 423424001
  
class GenderSelection extends StatefulWidget {
  @override
  _GenderSelectionState createState() => _GenderSelectionState();
}

class _GenderSelectionState extends State<GenderSelection> {
  String? sex = 'male';

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Text('Gender:'),
        const SizedBox(width: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Radio<String>(
              value: 'male',
              groupValue: sex,
              onChanged: (String? val) {
                setState(() {
                  sex = val;
                });
              },
            ),
            const Text('Male'),
          ],
        ),
        const SizedBox(width: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Radio<String>(
              value: 'female',
              groupValue: sex,
              onChanged: (String? val) {
                setState(() {
                  sex = val;
                });
              },
            ),
            const Text('Female'),
          ],
        ),
      ],
    );
  }
}