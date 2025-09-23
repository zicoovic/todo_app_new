import 'package:flutter/material.dart';
import 'package:todo_app_new/features/data/service/todo_service.dart';
import 'package:todo_app_new/features/presentation/widgets/custom_bottom_sheet.dart';
import 'package:todo_app_new/features/presentation/widgets/todo_list_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TodoService todoService = TodoService();
  @override
  @override
  void initState() {
    super.initState();
    loadData();
  }

  void loadData() async {
    await todoService.loadTodos();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('To-Do List')),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          await customBottom(context, todoService);
          setState(() {});
        },
      ),
      body: Column(
        mainAxisAlignment: todoService.todos.isEmpty
            ? MainAxisAlignment.center
            : MainAxisAlignment.start,
        children: [
          todoService.todos.isEmpty
              ? Center(
                  child: const Text(
                    'No Tasks',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                )
              : Expanded(
                  child: TodoListWidget(
                    todoService: todoService,
                    onUpdate: () {
                      setState(() {});
                    },
                  ),
                ),
        ],
      ),
    );
  }
}
