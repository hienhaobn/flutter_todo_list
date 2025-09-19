import 'package:flutter/material.dart';
import 'package:flutter_provider/models/task_model.dart';
import 'package:uuid/uuid.dart';

class TaskProvider extends ChangeNotifier {
  final List<Task> _tasks = [];

  List<Task> get tasks => _tasks;

  void addTask(String title) {
    String uuid = Uuid().v4();

    final newTask = Task(
      id: uuid,
      title: title,
      createdAt: DateTime.now(),
    );
    _tasks.add(newTask);
    notifyListeners();
  }

  void toggleTask(String id) {}

  void deleteTask(String id) {
    _tasks.removeWhere((task) => task.id == id);
    notifyListeners();
  }

  void clearCompleted() {}
}
