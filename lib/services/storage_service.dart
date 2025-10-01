import 'package:hive_flutter/hive_flutter.dart';
import '../models/task.dart';

class StorageService {
  static const String tasksBoxName = 'tasks';

  late Box<Task> _tasksBox;

  Future<void> init() async {
    await Hive.initFlutter();

    // Register adapters
    Hive.registerAdapter(TaskAdapter());
    Hive.registerAdapter(TaskCategoryAdapter());
    Hive.registerAdapter(TaskPriorityAdapter());

    // Open boxes
    _tasksBox = await Hive.openBox<Task>(tasksBoxName);
  }

  // CRUD Operations
  Future<void> addTask(Task task) async {
    await _tasksBox.put(task.id, task);
  }

  Future<void> updateTask(Task task) async {
    await _tasksBox.put(task.id, task);
  }

  Future<void> deleteTask(String taskId) async {
    await _tasksBox.delete(taskId);
  }

  Task? getTask(String taskId) {
    return _tasksBox.get(taskId);
  }

  List<Task> getAllTasks() {
    return _tasksBox.values.toList();
  }

  List<Task> getTasksByCategory(TaskCategory category) {
    return _tasksBox.values.where((task) => task.category == category).toList();
  }

  List<Task> getCompletedTasks() {
    return _tasksBox.values.where((task) => task.isCompleted).toList();
  }

  List<Task> getPendingTasks() {
    return _tasksBox.values.where((task) => !task.isCompleted).toList();
  }

  Future<void> deleteAllTasks() async {
    await _tasksBox.clear();
  }

  Box<Task> get tasksBox => _tasksBox;
}
