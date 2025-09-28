import 'package:flutter/material.dart';
import 'package:sesi3/main.dart';
import 'package:sesi3/widget_form/form_widget.dart';

class HomePage extends StatefulWidget{
  const HomePage({super.key});  

  @override
  State<HomePage> createState()=> _HomePageState();
}

class _HomePageState extends State<HomePage>{
  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text('PAM Week 5')),
      body: FormWidget()
    );
  }
}