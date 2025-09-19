import 'package:flutter/material.dart';
import 'package:flutter_provider/providers/task_provider.dart';
import 'package:provider/provider.dart';

class AddTaskWidget extends StatelessWidget {
  AddTaskWidget({super.key});

  final TextEditingController _textController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    void _addTask() {
      final task = _textController.text;
      if (task.isNotEmpty) {
        // Add task to your task list or state management solution
        context.read<TaskProvider>().addTask(task);
        _textController.clear();
      }
      Navigator.pop(context);
    }

    Future<dynamic> showBottomSheet() {
      return showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        builder: (context) => Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 16,
            right: 16,
            top: 16,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                autofocus: true,
                controller: _textController,
                decoration: InputDecoration(labelText: 'New Task'),
              ),
              SizedBox(height: 8),
              ElevatedButton(
                style: ButtonStyle(
                  minimumSize: WidgetStateProperty.all(
                    Size(double.infinity, 36),
                  ),
                ),
                onPressed: _addTask,
                child: Text('Add Task'),
              ),
              SizedBox(height: 16),
            ],
          ),
        ),
      );
    }

    return IconButton(onPressed: showBottomSheet, icon: Icon(Icons.add));
  }
}
