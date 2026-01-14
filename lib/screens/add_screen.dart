import 'package:flutter/material.dart';
import '../model.dart';

class AddScreen extends StatefulWidget {
  final Function(Todo) onAddTodo;
  final Function(int, String)? onEditTodo;
  final Todo? todoToEdit;
  final int? editIndex;

  const AddScreen({
    super.key,
    required this.onAddTodo,
    this.onEditTodo,
    this.todoToEdit,
    this.editIndex,
  });

  @override
  State<AddScreen> createState() => _AddScreenState();
}

class _AddScreenState extends State<AddScreen> {
  final TextEditingController todoController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.todoToEdit != null) {
      todoController.text = widget.todoToEdit!.title;
    }
  }

  void _saveTodo() {
    if (todoController.text.isNotEmpty) {
      if (widget.todoToEdit != null && widget.onEditTodo != null) {
        widget.onEditTodo!(widget.editIndex!, todoController.text);
      } else {
        widget.onAddTodo(Todo(title: todoController.text));
      }
      Navigator.pop(context);
    }
  }

  @override
  void dispose() {
    todoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isEditing = widget.todoToEdit != null;
    return Scaffold(
      appBar: AppBar(title: Text(isEditing ? "Edit Todo" : "Add Todo")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 300,
                child: TextField(
                  controller: todoController,
                  maxLines: 1,
                  decoration: InputDecoration(
                    hintText: "Enter your todo",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    prefixIcon: const Icon(Icons.task_alt),
                  ),
                  autofocus: true,
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _saveTodo,
                child: Text(isEditing ? "Save Todo" : "Add Todo"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
