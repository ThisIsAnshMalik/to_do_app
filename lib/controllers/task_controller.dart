import 'package:get/get.dart';
import '../models/task.dart';
import '../services/storage_service.dart';
import '../services/notification_service.dart';

class TaskController extends GetxController {
  final StorageService _storageService = Get.find<StorageService>();
  final NotificationService _notificationService =
      Get.find<NotificationService>();

  // Observable lists
  final RxList<Task> tasks = <Task>[].obs;
  final Rx<TaskCategory?> selectedCategory = Rx<TaskCategory?>(null);
  final RxBool showCompletedTasks = true.obs;

  @override
  void onInit() {
    super.onInit();
    loadTasks();
  }

  // Load all tasks
  void loadTasks() {
    tasks.value = _storageService.getAllTasks();
    sortTasks();
  }

  // Get filtered tasks based on category and completion status
  List<Task> get filteredTasks {
    var filteredList = tasks.toList();

    // Filter by category
    if (selectedCategory.value != null) {
      filteredList = filteredList
          .where((task) => task.category == selectedCategory.value)
          .toList();
    }

    // Filter by completion status
    if (!showCompletedTasks.value) {
      filteredList = filteredList.where((task) => !task.isCompleted).toList();
    }

    return filteredList;
  }

  // Get tasks by category
  Map<TaskCategory, int> get taskCountByCategory {
    final Map<TaskCategory, int> counts = {};
    for (var category in TaskCategory.values) {
      counts[category] = tasks
          .where((task) => task.category == category)
          .length;
    }
    return counts;
  }

  // Get statistics
  int get totalTasks => tasks.length;
  int get completedTasks => tasks.where((task) => task.isCompleted).length;
  int get pendingTasks => tasks.where((task) => !task.isCompleted).length;

  // Add task
  Future<void> addTask(Task task) async {
    await _storageService.addTask(task);
    tasks.add(task);
    sortTasks();

    // Schedule notification if due date is set and notification is enabled
    if (task.hasNotification &&
        task.dueDate != null &&
        task.dueDate!.isAfter(DateTime.now())) {
      await _notificationService.scheduleTaskNotification(
        id: task.id.hashCode,
        title: 'Task Reminder: ${task.title}',
        body: task.description.isEmpty
            ? 'Time to complete your task!'
            : task.description,
        scheduledDate: task.dueDate!,
      );
    }

    Get.snackbar(
      'Success',
      'Task added successfully',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // Update task
  Future<void> updateTask(Task task) async {
    await _storageService.updateTask(task);
    final index = tasks.indexWhere((t) => t.id == task.id);
    if (index != -1) {
      tasks[index] = task;
      sortTasks();
    }

    // Update notification
    if (task.hasNotification &&
        task.dueDate != null &&
        task.dueDate!.isAfter(DateTime.now())) {
      await _notificationService.cancelNotification(task.id.hashCode);
      await _notificationService.scheduleTaskNotification(
        id: task.id.hashCode,
        title: 'Task Reminder: ${task.title}',
        body: task.description.isEmpty
            ? 'Time to complete your task!'
            : task.description,
        scheduledDate: task.dueDate!,
      );
    } else {
      await _notificationService.cancelNotification(task.id.hashCode);
    }

    Get.snackbar(
      'Success',
      'Task updated successfully',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // Delete task
  Future<void> deleteTask(String taskId) async {
    await _storageService.deleteTask(taskId);
    tasks.removeWhere((task) => task.id == taskId);
    await _notificationService.cancelNotification(taskId.hashCode);

    Get.snackbar(
      'Success',
      'Task deleted successfully',
      snackPosition: SnackPosition.BOTTOM,
    );
  }

  // Toggle task completion
  Future<void> toggleTaskCompletion(Task task) async {
    final updatedTask = task.copyWith(isCompleted: !task.isCompleted);
    await updateTask(updatedTask);

    // Show completion notification
    if (updatedTask.isCompleted) {
      await _notificationService.showInstantNotification(
        id: DateTime.now().millisecondsSinceEpoch,
        title: 'Task Completed! 🎉',
        body: updatedTask.title,
      );
    }
  }

  // Filter by category
  void filterByCategory(TaskCategory? category) {
    selectedCategory.value = category;
  }

  // Toggle show completed tasks
  void toggleShowCompleted() {
    showCompletedTasks.value = !showCompletedTasks.value;
  }

  // Sort tasks
  void sortTasks() {
    tasks.sort((a, b) {
      // First by completion status
      if (a.isCompleted != b.isCompleted) {
        return a.isCompleted ? 1 : -1;
      }
      // Then by priority (high to low)
      if (a.priority != b.priority) {
        return b.priority.index.compareTo(a.priority.index);
      }
      // Then by due date
      if (a.dueDate != null && b.dueDate != null) {
        return a.dueDate!.compareTo(b.dueDate!);
      } else if (a.dueDate != null) {
        return -1;
      } else if (b.dueDate != null) {
        return 1;
      }
      // Finally by creation date
      return b.createdAt.compareTo(a.createdAt);
    });
  }

  // Clear completed tasks
  Future<void> clearCompletedTasks() async {
    final completedTasks = tasks.where((task) => task.isCompleted).toList();
    for (var task in completedTasks) {
      await deleteTask(task.id);
    }
  }
}
