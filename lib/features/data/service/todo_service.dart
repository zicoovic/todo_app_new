import 'package:todo_app_new/features/data/models/todo.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TodoService {
  List<Todo> todos = <Todo>[];
  Todo? lastDeletedTodo;
  int? lastDeletedTodoIndex;

  Future<void> addTodo(Todo newTodo) async {
    todos.add(newTodo);
    await saveTodos();
  }

  Future<void> saveTodos() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    List<String> todosAsText = [];
    for (Todo todo in todos) {
      String todoText =
          "${todo.title}|||${todo.description}|||${todo.priority.name}";
      todosAsText.add(todoText);
    }

    await prefs.setStringList('my_todos', todosAsText);
  }

  Future<void> loadTodos() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? savedTodos = prefs.getStringList('my_todos');
    bool isFirstRun = savedTodos == null || savedTodos.isEmpty;

    if (savedTodos != null) {
      todos = [];
      for (String todoText in savedTodos) {
        List<String> parts = todoText.split('|||');

        todos.add(
          Todo(
            title: parts[0],
            description: parts[1],
            priority: Priority.values.firstWhere((p) => p.name == parts[2]),
          ),
        );
      }
    } else if (isFirstRun) {
      todos = [
        Todo(
          title: 'Buy milk',
          description: 'Go to the store and buy milk',
          priority: Priority.urgent,
        ),
        Todo(
          title: 'Buy eggs',
          description: 'Go to the store and buy eggs',
          priority: Priority.urgent,
        ),
      ];

      await saveTodos();
      await prefs.setBool('isFirstRun', false);
    }
  }

  Future<void> deleteTodo(int index) async {
    lastDeletedTodo = todos[index];
    lastDeletedTodoIndex = index;
    todos.removeAt(index);
    await saveTodos();
  }

  Future<void> undoDelete() async {
    if (lastDeletedTodo != null && lastDeletedTodoIndex != null) {
      todos.insert(lastDeletedTodoIndex!, lastDeletedTodo!);
      await saveTodos();
      lastDeletedTodo = null;
      lastDeletedTodoIndex = null;
    }
  }
}
