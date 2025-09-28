import 'package:flutter/material.dart';
  // NAMA : OKTOVA YOGA PRADITIA SAMOSIR
  // NIM : 423424001
  

import 'package:week5_tugas/widget_form/agree_term_widget.dart';
import 'package:week5_tugas/widget_form/favorite_language_dropdown.dart';
import 'package:week5_tugas/widget_form/BottomNavbarWidget.dart';
import 'package:week5_tugas/widget_form/date_picker_page.dart';
import 'package:week5_tugas/widget_form/dialog_widget.dart';
import 'package:week5_tugas/widget_form/drawer_widget.dart';
import 'package:week5_tugas/widget_form/favorite_language_dropdown.dart';
import 'package:week5_tugas/widget_form/form_widget.dart';
import 'package:week5_tugas/widget_form/gender_selection.dart';
import 'package:week5_tugas/widget_form/instagram_connect_switch.dart';
import 'package:week5_tugas/widget_form/name_text_field.dart';
import 'package:week5_tugas/widget_form/navigation_pop.dart';
import 'package:week5_tugas/widget_form/navigation_push.dart';
import 'package:week5_tugas/widget_form/silver_widget.dart';
import 'package:week5_tugas/widget_form/tabbar_widget.dart';



class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage>{
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('PAM WEEK 5')),
      body:  DrawerWidget(),
    );
  }
}