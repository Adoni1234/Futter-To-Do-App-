import 'package:flutter/foundation.dart';

import '../models/task.dart';
import '../services/database_service.dart';


class TaskController extends ChangeNotifier {
  final DatabaseService _dbService = DatabaseService.instance;

  List<Task> _tasks = [];
  List<Task> get tasks => List.unmodifiable(_tasks);


  Future<void> loadTasks() async {
    _tasks = await _dbService.getTasks();
    notifyListeners();
  }


  Future<void> addTask(String title, {String description = ''}) async {
    final trimmedTitle = title.trim();
    if (trimmedTitle.isEmpty) return;

    final newTask = Task(title: trimmedTitle, description: description);
    await _dbService.insertTask(newTask);
    await loadTasks();
  }


  Future<void> toggleCompleted(Task task) async {
    final updated = task.copyWith(completed: !task.completed);
    await _dbService.updateTask(updated);
    await loadTasks();
  }

  Future<void> deleteTask(int id) async {
    await _dbService.deleteTask(id);
    await loadTasks();
  }
}
