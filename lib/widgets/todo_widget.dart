import 'package:flutter/material.dart';
import '../models/todo_model.dart';

class Todo extends StatelessWidget {
  final TodoModel todo;
  final ValueChanged<bool?> onChanged;
  final VoidCallback onDelete; 
  const Todo({
    super.key,
    required this.todo,
    required this.onChanged,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            todo.title,
            style: TextStyle(
              fontSize: 18,
              decoration: todo.isDone ? TextDecoration.lineThrough : null,
            ),
          ),
        ),
        Checkbox(
          value: todo.isDone,
          onChanged: onChanged,
        ),
        IconButton(
          icon: const Icon(Icons.delete, color: Colors.red),
          onPressed: onDelete,
        ),
      ],
    );
  }
}
