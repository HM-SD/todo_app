import '../models/task_model.dart';

class TaskService {
  final List<Task> _tasks = [];

  /// Returns all tasks
  List<Task> getTasks() => _tasks;

  /// Adds a new task
  void addTask(Task task) {
    _tasks.add(task);
  }

  /// Updates an existing task
  void updateTask(Task updatedTask) {
    final index = _tasks.indexWhere((task) => task.id == updatedTask.id);
    if (index != -1) {
      _tasks[index] = updatedTask;
    }
  }

  /// Deletes a task by ID
  void deleteTask(String id) {
    _tasks.removeWhere((task) => task.id == id);
  }

  /// Returns a task by ID, or null if not found
  Task? getTaskById(String id) {
    try {
      return _tasks.firstWhere((task) => task.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Returns tasks filtered by category
  List<Task> getTasksByCategory(String category) {
    return _tasks.where((task) => task.category == category).toList();
  }

  /// Returns completed tasks
  List<Task> getCompletedTasks() {
    return _tasks.where((task) => task.isCompleted).toList();
  }

  /// Returns pending tasks
  List<Task> getPendingTasks() {
    return _tasks.where((task) => !task.isCompleted).toList();
  }
}

