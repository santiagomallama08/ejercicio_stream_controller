import 'package:flutter/material.dart';
import 'screens/turn_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sistema de Turnos',
      debugShowCheckedModeBanner: false,
      home: TurnScreen(),
    );
  }
}
