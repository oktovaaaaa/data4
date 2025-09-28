import 'package:flutter/material.dart';
import 'package:sesi2/widget_form/form_widget.dart';

// NAMA : OKTOVA YOGA PRADITIA SAMOSIR
// NIM : 423424001

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('PAM WEEK 5')),
      body: FormWidget(),
    );
  }
}
