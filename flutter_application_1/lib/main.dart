import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Name {
  String _firstName;
  String _lastName;
  Name({required String firstName, required String lastName})
    : _firstName = firstName,
      _lastName = lastName;
  
  String get fullName => '$_firstName $_lastName';
  String get firstName => _firstName;
  String get lastName => _lastName;
  void set firstName(String value) => _firstName = value;
  void set lastName(String value) => _lastName = value;
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    Name name = Name(firstName: "Анастасія", lastName: "Двойнішнікова");

    final Shader gradText = const LinearGradient(colors: [Colors.purple, Colors.orange])
    .createShader(const Rect.fromLTWH(0.0, 0.0, 440.0, 80.0));
    
    return MaterialApp(
      home: Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.purple[300],
        title: Text("Name App"),
        
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text(name.fullName, textAlign: TextAlign.center, 
            style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.bold,
              foreground: Paint()..shader = gradText,
            ),),
          ],
        ),
      ),
      )
    );
  
  }
}

