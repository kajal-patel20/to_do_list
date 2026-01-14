import 'package:flutter/material.dart';
import '../model.dart';
import '../tile.dart';

class ListScreen extends StatelessWidget {
  final List<Todo> todos;
  final Function(int) onEdit;
  final Function(int) onDelete;
  final Function(int) onToggle;

  const ListScreen({
    required this.onToggle,
    required this.todos,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: todos.length,
      itemBuilder: (context, index) {
        return TodoTile(
          todo: todos[index],
          index: index,
          onToggle: onToggle,
          onEdit: onEdit,
          onDelete: onDelete,
        );
      }
    );
  }
}
