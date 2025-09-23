import 'package:flutter/material.dart';
import 'package:todo_app_new/features/data/models/todo.dart';
import 'package:todo_app_new/features/data/service/todo_service.dart';
import 'package:todo_app_new/features/presentation/widgets/custom_form_field.dart';

Future<dynamic> customBottom(BuildContext context, TodoService todoService) {
  final TextEditingController titleController = TextEditingController();
  final TextEditingController descriptionController = TextEditingController();
  String selectedPriority = 'urgent';

  priorityFromString(String priority) {
    switch (priority) {
      case 'urgent':
        return Priority.urgent;
      case 'high':
        return Priority.high;
      case 'medium':
        return Priority.medium;
      case 'low':
        return Priority.low;
      default:
        return Priority.low;
    }
  }

  return showModalBottomSheet(
    context: context,
    builder: (context) => StatefulBuilder(
      builder: (context, setModalState) => SizedBox(
        height: 300,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Add your Task!'),
                const SizedBox(height: 20),
                CustomFormField(
                  hintText: 'Title',
                  labelText: 'Enter the task title',
                  controller: titleController,
                ),
                const SizedBox(height: 10),
                CustomFormField(
                  hintText: 'description',
                  labelText: 'Enter description',
                  controller: descriptionController,
                ),
                const SizedBox(height: 10),
                DropdownButtonFormField<String>(
                  value: selectedPriority,
                  items: const [
                    DropdownMenuItem(value: 'urgent', child: Text('Urgent')),
                    DropdownMenuItem(value: 'high', child: Text('High')),
                    DropdownMenuItem(value: 'medium', child: Text('Medium')),
                    DropdownMenuItem(value: 'low', child: Text('Low')),
                  ],
                  onChanged: (value) {
                    setModalState(() {
                      selectedPriority = value!;
                    });
                  },
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () async {
                    final navigator = Navigator.of(context);
                    try {
                      await todoService.addTodo(
                        Todo(
                          title: titleController.text,
                          description: descriptionController.text,
                          priority: priorityFromString(selectedPriority),
                        ),
                      );
                      if (context.mounted) {
                        navigator.pop();
                      }
                    } catch (e) {
                      if (context.mounted) {
                        navigator.pop();
                      }
                    }
                  },
                  child: const Text('Add Task'),
                ),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}
