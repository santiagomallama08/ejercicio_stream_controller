import 'package:flutter/material.dart';

class PatientCard extends StatelessWidget {
  final String name;
  final bool isCurrent;

  const PatientCard({
    required this.name,
    this.isCurrent = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: isCurrent ? Colors.lightGreen[100] : null,
      margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 20),
      child: ListTile(
        leading: Icon(Icons.person),
        title: Text(name),
        subtitle: isCurrent ? Text("En atención", style: TextStyle(color: Colors.green)) : null,
      ),
    );
  }
}
