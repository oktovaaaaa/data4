import 'package:flutter/material.dart';
import 'package:week4/widget_basic/avatar1.dart';
import 'package:week4/widget_basic/container1.dart';
import 'package:week4/widget_basic/row1.dart';
import 'package:week4/widget_basic/button.dart';
import 'package:week4/widget_basic/button1.dart';
import 'package:week4/widget_basic/column1.dart';
import 'package:week4/widget_basic/expanded_widget.dart';
import 'package:week4/widget_basic/gridView_Widget.dart';
import 'package:week4/widget_basic/icon1.dart';
import 'package:week4/widget_basic/image1.dart';
import 'package:week4/widget_basic/ListViewWidget.dart';
import 'package:week4/widget_basic/padding_widget.dart';
import 'package:week4/widget_basic/sized_box.dart';
import 'package:week4/widget_basic/stack_widget.dart';
import 'package:week4/widget_basic/text1.dart';
import 'package:week4/widget_basic/wrap_widget.dart';





class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('PAM WEEK 4')),
      body:  WrapWidget(),
    );
  }
}