import '../enums/task_priority.dart';

class Task {
  String title;
  bool isCompleted;
  TaskPriority priority;
  String tag;

  Task({
    required this.title,
    this.isCompleted = false,
    this.priority = TaskPriority.medium,
    this.tag = 'General',
  });
}
