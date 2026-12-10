import 'package:flutter/material.dart';
import 'package:update_practice/screens/myScreen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: Myscreen());
  }
}
