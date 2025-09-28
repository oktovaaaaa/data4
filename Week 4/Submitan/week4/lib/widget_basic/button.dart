import 'package:flutter/material.dart';

class Button extends StatefulWidget{
  const Button({super.key});

  @override 
  State<Button> createState() => _Button1State(); 
}

class _Button1State extends State<Button>{
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
      ),
      body: Container(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: [
            ElevatedButton(
              onPressed: (){},
              style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20)
              ),
              shadowColor: Colors.grey[200],
            ), child: Text(
             "Add to cart".toUpperCase(),
             style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
              color: Colors.white,
             ), 
            )
            )
          ],
        ),
      ),
    );
  }
}