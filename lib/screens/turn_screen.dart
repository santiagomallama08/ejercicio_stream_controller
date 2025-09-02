import 'package:flutter/material.dart';
import '../services/turn_service.dart';
import '../components/patient_card.dart';

class TurnScreen extends StatefulWidget {
  @override
  _TurnScreenState createState() => _TurnScreenState();
}

class _TurnScreenState extends State<TurnScreen> {
  final TextEditingController _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _registerPatient() {
    final name = _controller.text.trim();
    if (name.isNotEmpty) {
      turnService.addPatient(name);
      _controller.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Sistema de Turnos")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            StreamBuilder<String?>(
              stream: turnService.currentPatientStream,
              builder: (context, snapshot) {
                final current = snapshot.data;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Paciente actual:", style: TextStyle(fontSize: 18)),
                    SizedBox(height: 10),
                    Text(
                      current ?? "Esperando paciente...",
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    ),
                  ],
                );
              },
            ),
            const SizedBox(height: 30),
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: "Nombre del paciente",
                border: OutlineInputBorder(),
              ),
              onSubmitted: (_) => _registerPatient(),
            ),
            SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _registerPatient,
                    child: Text("Registrar paciente"),
                  ),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => turnService.nextPatient(),
                  child: Text("Siguiente"),
                )
              ],
            ),
            SizedBox(height: 30),
            Text("Lista de pacientes:", style: TextStyle(fontSize: 18)),
            const SizedBox(height: 10),
            Expanded(
              child: StreamBuilder<List<String>>(
                stream: turnService.queueStream,
                builder: (context, snapshot) {
                  final list = snapshot.data ?? [];

                  if (list.isEmpty) {
                    return Center(child: Text("No hay pacientes registrados"));
                  }

                  return StreamBuilder<String?>(
                    stream: turnService.currentPatientStream,
                    builder: (context, currentSnapshot) {
                      final currentPatient = currentSnapshot.data;

                      return ListView.builder(
                        itemCount: list.length,
                        itemBuilder: (context, index) {
                          final name = list[index];
                          return PatientCard(
                            name: name,
                            isCurrent: name == currentPatient,
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
