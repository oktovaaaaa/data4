import 'package:flutter/material.dart';

  // NAMA : OKTOVA YOGA PRADITIA SAMOSIR
  // NIM : 423424001
  
class DrawerWidget extends StatefulWidget {
  @override
  _DrawerWidgetState createState() => _DrawerWidgetState();
}

class _DrawerWidgetState extends State<DrawerWidget> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("FIC - Drawer"),
        actions: const [],
      ), 
      endDrawer: Drawer(
        child: Container(
          color: Colors.white,
          child: ListView(
            padding: const EdgeInsets.all(0),
            children: [
              Container(
                color: Colors.blue[100],
                child: UserAccountsDrawerHeader(
                  currentAccountPicture: const CircleAvatar(
                    child: FlutterLogo(size: 50),
                  ), 
                  decoration: BoxDecoration(color: Colors.grey[200]),
                  accountName: const Text(
                    'Tegar',
                    style: TextStyle(
                      color: Colors.black,
                    ), 
                  ), 
                  accountEmail: const Text(
                    'tegar.dev@gmail.com',
                    style: TextStyle(
                      color: Colors.black,
                    ), 
                  ), 
                ), 
              ), 
              ListTile(
                title: const Text('Menu 1'),
                onTap: () {
                  Navigator.of(context).pop();
                },
              ), 
              ListTile(
                title: const Text('Menu 2'),
                onTap: () {},
              ),
            ],
          ), 
        ), 
      ), 
    );
  }
}