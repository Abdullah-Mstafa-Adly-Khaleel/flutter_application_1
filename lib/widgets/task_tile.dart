import 'package:flutter/material.dart';
import '../models/classes/task.dart';
import '../models/enums/task_priority.dart';

class TaskTile extends StatelessWidget {
  final Task task;
  final VoidCallback onToggle;
  final VoidCallback onDelete;

  const TaskTile({
    super.key,
    required this.task,
    required this.onToggle,
    required this.onDelete,
  });

  Color _getPriorityColor(TaskPriority priority) {
    switch (priority) {
      case TaskPriority.high:
        return const Color(0xffef4444); // Red
      case TaskPriority.medium:
        return const Color(0xfff59e0b); // Orange
      case TaskPriority.low:
        return const Color(0xff10b981); // Green
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: task.isCompleted ? const Color(0xfff8fafc) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border(
          left: BorderSide(
            color: task.isCompleted
                ? Colors.grey.shade300
                : _getPriorityColor(task.priority),
            width: 5,
          ),
        ),
        boxShadow: task.isCompleted
            ? []
            : [
                BoxShadow(
                  color: const Color(0x05000000), // Black with ~2% opacity
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        child: Row(
          children: [
            // Checkbox button
            InkWell(
              onTap: onToggle,
              child: Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  color: task.isCompleted
                      ? const Color(0xff5c73e7)
                      : Colors.transparent,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(
                    color: task.isCompleted
                        ? const Color(0xff5c73e7)
                        : const Color(0xff94a3b8),
                    width: 2,
                  ),
                ),
                child: task.isCompleted
                    ? const Icon(
                        Icons.check,
                        size: 16,
                        color: Colors.white,
                    )
                    : null,
              ),
            ),
            const SizedBox(width: 16),

            // Task title + Tag capsule
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    task.title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: task.isCompleted
                          ? const Color(0xffcbd5e1)
                          : const Color(0xff334155),
                      decoration: task.isCompleted
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Tag capsule
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: task.isCompleted
                          ? const Color(0xfff1f5f9)
                          : const Color(0xffe0e7ff),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      task.tag,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: task.isCompleted
                            ? Colors.grey
                            : const Color(0xff3b59c9),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Delete button
            IconButton(
              icon: Icon(
                Icons.delete_outline,
                color: task.isCompleted
                    ? const Color(0xffe2e8f0)
                    : const Color(0xfff43f5e),
              ),
              onPressed: onDelete,
            ),
          ],
        ),
      ),
    );
  }
}
