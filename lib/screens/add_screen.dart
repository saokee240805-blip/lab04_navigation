import 'package:flutter/material.dart';
import '../models/task.dart';

class AddScreen extends StatelessWidget {
  const AddScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Add - 67122960')),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            autofocus: true,
            decoration: const InputDecoration(
              labelText: 'Task title',
              hintText: 'พิมพ์ชื่องานแล้วกด Enter',
              border: OutlineInputBorder(),
            ),
            onSubmitted: (text) {
              final t = text.trim();
              if (t.isEmpty) return; // stay here
              Navigator.pop(context, Task(t));
            },
          ),
        ),
      );
}