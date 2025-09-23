import 'package:flutter/material.dart';
import 'package:todo_app_new/features/data/service/todo_service.dart';

class TodoListWidget extends StatefulWidget {
  const TodoListWidget({
    super.key,
    required this.todoService,
    required this.onUpdate,
  });

  final TodoService todoService;
  final VoidCallback onUpdate;

  @override
  State<TodoListWidget> createState() => _TodoListWidgetState();
}

class _TodoListWidgetState extends State<TodoListWidget> {
  @override
  Widget build(BuildContext context) {
    return ReorderableListView.builder(
      itemCount: widget.todoService.todos.length,
      onReorder: (oldIndex, newIndex) {
        setState(() {
          if (newIndex > oldIndex) {
            newIndex -= 1;
          }
          final item = widget.todoService.todos.removeAt(oldIndex);
          widget.todoService.todos.insert(newIndex, item);
          widget.todoService.saveTodos();
        });
        widget.onUpdate();
      },
      itemBuilder: (_, index) {
        return Padding(
          key: Key('${widget.todoService.todos[index].title}_$index'),
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Dismissible(
            confirmDismiss: (_) async {
              return await showDialog<bool>(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Delete task'),
                  content: const Text(
                    'Are you sure you want to delete this task?',
                  ),
                  actions: [
                    TextButton(
                      child: const Text('Cancel'),
                      onPressed: () => Navigator.pop(context, false),
                    ),
                    TextButton(
                      child: const Text('Delete'),
                      onPressed: () {
                        String todoTitle =
                            widget.todoService.todos[index].title;
                        widget.todoService.deleteTodo(index);
                        Navigator.pop(context, true);
                        widget.onUpdate();
                        setState(() {});
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('"$todoTitle" has been deleted.'),
                            action: SnackBarAction(
                              label: 'Undo',
                              onPressed: () async {
                                await widget.todoService.undoDelete();
                                widget.onUpdate();
                              },
                            ),
                            duration: const Duration(seconds: 4),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              );
            },
            key: Key('dismiss_${widget.todoService.todos[index].title}_$index'),
            direction: DismissDirection.endToStart,
            background: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: Colors.red,
              ),
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 16),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(4),
                color: widget.todoService.todos[index].priority.color
                    .withOpacity(0.5),
              ),
              padding: const EdgeInsets.only(left: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.todoService.todos[index].title,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(widget.todoService.todos[index].description),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4),
                          color: widget.todoService.todos[index].priority.color,
                        ),
                        child: Text(
                          widget.todoService.todos[index].priority.title,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(Icons.drag_handle),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
