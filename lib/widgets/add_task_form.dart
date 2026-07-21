import 'package:flutter/material.dart';
import '../models/enums/task_priority.dart';

class AddTaskForm extends StatefulWidget {
  final Function(String title, TaskPriority priority, String tag) onTaskAdded;

  const AddTaskForm({
    super.key,
    required this.onTaskAdded,
  });

  @override
  State<AddTaskForm> createState() => _AddTaskFormState();
}

class _AddTaskFormState extends State<AddTaskForm> {
  final TextEditingController _taskController = TextEditingController();
  final TextEditingController _tagController = TextEditingController();
  TaskPriority _selectedPriority = TaskPriority.medium;

  void _submitTask() {
    final title = _taskController.text.trim();
    if (title.isNotEmpty) {
      final tag = _tagController.text.trim().isNotEmpty
          ? _tagController.text.trim()
          : 'General';
      widget.onTaskAdded(title, _selectedPriority, tag);
      
      // Clear fields and reset priority
      _taskController.clear();
      _tagController.clear();
      setState(() {
        _selectedPriority = TaskPriority.medium;
      });
    }
  }

  @override
  void dispose() {
    _taskController.dispose();
    _tagController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color(0x08000000), // Black with ~3% opacity
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          // Row 1: Task text input
          Row(
            children: [
              const Icon(
                Icons.playlist_add_check,
                color: Color(0xff94a3b8),
                size: 28,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: TextField(
                  controller: _taskController,
                  decoration: const InputDecoration(
                    hintText: 'Add a new task...',
                    hintStyle: TextStyle(color: Color(0xff94a3b8)),
                    border: InputBorder.none,
                  ),
                ),
              ),
            ],
          ),
          const Divider(height: 20, color: Color(0xfff1f5f9)),

          // Row 2: Priority selection, Tag input, and Add button
          Row(
            children: [
              // Priority dropdown
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  color: const Color(0xfff1f5f9),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<TaskPriority>(
                    value: _selectedPriority,
                    onChanged: (value) {
                      if (value != null) {
                        setState(() {
                          _selectedPriority = value;
                        });
                      }
                    },
                    items: const [
                      DropdownMenuItem(
                        value: TaskPriority.low,
                        child: Text(
                          'Low',
                          style: TextStyle(fontSize: 13),
                        ),
                      ),
                      DropdownMenuItem(
                        value: TaskPriority.medium,
                        child: Text(
                          'Medium',
                          style: TextStyle(fontSize: 13),
                        ),
                      ),
                      DropdownMenuItem(
                        value: TaskPriority.high,
                        child: Text(
                          'High',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.red,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),

              // Tag input field
              Expanded(
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    color: const Color(0xfff1f5f9),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: TextField(
                    controller: _tagController,
                    style: const TextStyle(fontSize: 13),
                    decoration: const InputDecoration(
                      hintText: 'Tag (e.g. Work)',
                      hintStyle: TextStyle(color: Color(0xff94a3b8)),
                      border: InputBorder.none,
                      isDense: true,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),

              // Add button
              ElevatedButton(
                onPressed: _submitTask,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff3b59c9),
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                ),
                child: const Icon(Icons.add, size: 20),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
