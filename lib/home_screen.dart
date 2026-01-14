import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'api.dart';
import 'model.dart';
import 'screens/list_screen.dart';
import 'screens/add_screen.dart';
import 'data/db.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  List<Todo> todos = [];

  final dbHelper = DBHelper();

  @override
  void initState() {
    super.initState();
    _loadTodos();
  }

  void _loadTodos() async {
    final loadedTods = await dbHelper.getAllTodos();
    setState(() {
      todos = loadedTods;
    });
  }

  Future<void> _fetchFromAPI() async {
    try {
      final Url = Uri.parse('https://dummyjson.com/todos');
      var response = await http.get(Url);
      if (response.statusCode == 200) {
        final result = jsonDecode(response.body);
        final todoListData = todo_list.fromJson(result);

        if (todoListData.todos != null) {
          for (var apiTodo in todoListData.todos!) {
            Todo newTodo = Todo(
              title: apiTodo.todo ?? 'No Title',
              isDone: apiTodo.completed ?? false,
            );
            await dbHelper.addTodo(newTodo);
          }
          _loadTodos();
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Todos fetched from API')),
          );
        }
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error fetching todos: $e')));
    }
  }

  void addTodoFromScreen(Todo todo) async {
    await dbHelper.addTodo(todo);
    _loadTodos();
  }

  void editTodo(int index) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddScreen(
          onAddTodo: addTodoFromScreen,
          onEditTodo: _updateTodo,
          todoToEdit: todos[index],
          editIndex: index,
        ),
      ),
    );
  }

  void _updateTodo(int index, String newTitle) async {
    todos[index].title = newTitle;
    await dbHelper.updateTodo(todos[index].id!, todos[index]);
    setState(() {});
  }

  void navigateToAddScreen() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AddScreen(onAddTodo: addTodoFromScreen),
      ),
    );
  }

  void deleteTodo(int index) async {
    await dbHelper.deleteTodo(todos[index].id!);
    setState(() {
      todos.removeAt(index);
    });
  }

  void toggleTodoStatus(int index) async {
    todos[index].isDone = !todos[index].isDone;
    await dbHelper.updateTodo(todos[index].id!, todos[index]);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Todo List"),
        actions: [
          IconButton(
            icon: const Icon(Icons.download),
            onPressed: _fetchFromAPI,
            tooltip: 'Fetch Todos from API',
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: navigateToAddScreen,
        child: const Icon(Icons.add),
      ),
      body: ListScreen(
        todos: todos,
        onEdit: editTodo,
        onDelete: deleteTodo,
        onToggle: toggleTodoStatus,
      ),
    );
  }
}
