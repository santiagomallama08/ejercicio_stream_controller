import 'dart:async';

class TurnService {
  final List<String> _queue = [];
  String? _currentPatient;

  final StreamController<List<String>> _queueController = StreamController.broadcast();
  final StreamController<String?> _currentController = StreamController.broadcast();

  Stream<List<String>> get queueStream => _queueController.stream;
  Stream<String?> get currentPatientStream => _currentController.stream;

  void addPatient(String name) {
    _queue.add(name);
    _queueController.sink.add(_queue);
    _setFirstIfEmpty();
  }

  void _setFirstIfEmpty() {
    if (_currentPatient == null && _queue.isNotEmpty) {
      _currentPatient = _queue.first; 
      _currentController.sink.add(_currentPatient);
      _queueController.sink.add(_queue);
    }
  }

  void nextPatient() {
    if (_queue.isNotEmpty) {
      _queue.removeAt(0); 
      _currentPatient = _queue.isNotEmpty ? _queue.first : null;
    } else {
      _currentPatient = null;
    }

    _currentController.sink.add(_currentPatient);
    _queueController.sink.add(_queue);
  }

  void dispose() {
    _queueController.close();
    _currentController.close();
  }
}

final turnService = TurnService(); // Singleton
