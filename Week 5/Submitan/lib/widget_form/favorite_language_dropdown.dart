import 'package:flutter/material.dart';

  // NAMA : OKTOVA YOGA PRADITIA SAMOSIR
  // NIM : 423424001
  

class FavoriteLanguageDropdown extends StatefulWidget {
  @override

  _FavoriteLanguageDropdownState createState() =>
      _FavoriteLanguageDropdownState();
}

class _FavoriteLanguageDropdownState extends State<FavoriteLanguageDropdown> {

  String? selectedLanguage = 'Dart'; 


  final List<String> languages = ['Dart', 'Python', 'JavaScript', 'Kotlin'];

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text('Your favorite language:'),
        const SizedBox(width: 10),
        DropdownButton<String>(
          value: selectedLanguage,
          
          items: languages.map((String language) {
            return DropdownMenuItem<String>(
              value: language,
              child: Text(language),
            );
          }).toList(),

          onChanged: (String? newValue) {
            setState(() {
              selectedLanguage = newValue;
            });
          },
        ),
      ],
    );
  }
}