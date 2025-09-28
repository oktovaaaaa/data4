import 'package:flutter/material.dart';

class Avatar1 extends StatefulWidget{
  const Avatar1({super.key});

  @override
  State<Avatar1> createState() => _Avatar1State();
  }

class _Avatar1State extends State<Avatar1> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Simple Code'),
      ),
      body: Container(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start, 
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage(
                "https://i.pinimg.com/736x/58/36/c1/5836c1bac68ff568c5391a814f7c2ac0.jpg",
              ),
            ),
          ],
        ),
      ),
    );
  }
}
