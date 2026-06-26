import 'dart:collection';
import 'package:flutter/foundation.dart';

class TodoProvider extends ChangeNotifier {
  final List<String> _tasks = [];

  UnmodifiableListView<String> get tasks => UnmodifiableListView(_tasks);

  void addTask(String task) {
    if (task.trim().isNotEmpty) {
      _tasks.add(task.trim());
      notifyListeners();
    }
  }

  void removeAll() {
    _tasks.clear();
    notifyListeners();
  }
}
