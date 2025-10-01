import 'package:hive/hive.dart';

part 'task.g.dart';

@HiveType(typeId: 0)
class Task extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String description;

  @HiveField(3)
  bool isCompleted;

  @HiveField(4)
  DateTime createdAt;

  @HiveField(5)
  DateTime? dueDate;

  @HiveField(6)
  TaskCategory category;

  @HiveField(7)
  TaskPriority priority;

  @HiveField(8)
  bool hasNotification;

  Task({
    required this.id,
    required this.title,
    this.description = '',
    this.isCompleted = false,
    required this.createdAt,
    this.dueDate,
    this.category = TaskCategory.personal,
    this.priority = TaskPriority.medium,
    this.hasNotification = false,
  });

  Task copyWith({
    String? id,
    String? title,
    String? description,
    bool? isCompleted,
    DateTime? createdAt,
    DateTime? dueDate,
    TaskCategory? category,
    TaskPriority? priority,
    bool? hasNotification,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      isCompleted: isCompleted ?? this.isCompleted,
      createdAt: createdAt ?? this.createdAt,
      dueDate: dueDate ?? this.dueDate,
      category: category ?? this.category,
      priority: priority ?? this.priority,
      hasNotification: hasNotification ?? this.hasNotification,
    );
  }
}

@HiveType(typeId: 1)
enum TaskCategory {
  @HiveField(0)
  personal,

  @HiveField(1)
  work,

  @HiveField(2)
  shopping,

  @HiveField(3)
  health,

  @HiveField(4)
  other,
}

@HiveType(typeId: 2)
enum TaskPriority {
  @HiveField(0)
  low,

  @HiveField(1)
  medium,

  @HiveField(2)
  high,
}

extension TaskCategoryExtension on TaskCategory {
  String get displayName {
    switch (this) {
      case TaskCategory.personal:
        return 'Personal';
      case TaskCategory.work:
        return 'Work';
      case TaskCategory.shopping:
        return 'Shopping';
      case TaskCategory.health:
        return 'Health';
      case TaskCategory.other:
        return 'Other';
    }
  }

  String get icon {
    switch (this) {
      case TaskCategory.personal:
        return '👤';
      case TaskCategory.work:
        return '💼';
      case TaskCategory.shopping:
        return '🛒';
      case TaskCategory.health:
        return '❤️';
      case TaskCategory.other:
        return '📝';
    }
  }
}

extension TaskPriorityExtension on TaskPriority {
  String get displayName {
    switch (this) {
      case TaskPriority.low:
        return 'Low';
      case TaskPriority.medium:
        return 'Medium';
      case TaskPriority.high:
        return 'High';
    }
  }
}
