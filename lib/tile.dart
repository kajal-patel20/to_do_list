import 'package:flutter/material.dart';
import 'model.dart';

class TodoTile extends StatelessWidget {
  final Todo todo;
  final int index;
  final Function(int) onToggle;
  final Function(int) onEdit;
  final Function(int) onDelete;

  const TodoTile({
    required this.todo,
    required this.index,
    required this.onToggle,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context){
    return ListTile(
      leading: Checkbox(
        value: todo.isDone, 
        onChanged: (bool? value) {
          if (value == true){
            showDialog(
              context: context, 
              builder: (BuildContext context){
                return AlertDialog(
                  title: const Text('Mark as Completed?'),
                  content: const Text ('Are you sure you want to mark this task as completed?'),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: const Text('Cancel'),
                    ),
                    TextButton(onPressed: (){
                      onToggle(index);
                      Navigator.of( context).pop();
                    },
                    child: const Text('Yes'),
                    ),
                  ],
                );
              },
            );
          } else {
            onToggle(index);
          }
        },
      ),
      title: Text(
        todo.title,
        style: TextStyle(
          decoration: todo.isDone ? TextDecoration.lineThrough : null,
          color: todo.isDone ? Colors.grey : Colors.black,
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (todo.isDone)
            const Icon(
              Icons.check_circle,
              color: Colors.green)
          else
          ...[
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () => onEdit(index),
          ),
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () => onDelete(index),
          ),
        ],
        ],
      ),
    );
  }
}
