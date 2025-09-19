import 'package:flutter/material.dart';
import 'package:flutter_provider/models/task_model.dart';
import 'package:flutter_provider/providers/task_provider.dart';
import 'package:flutter_provider/screens/main/widgets/home/add_task_widget.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _textController = TextEditingController();

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  Widget _buildTasks() {
    return Consumer<TaskProvider>(
      builder: (context, taskProvider, child) {
        return Expanded(
          child: ListView.builder(
            itemCount: taskProvider.tasks.length,
            itemBuilder: (context, index) {
              return ListTile(
                title: Text(taskProvider.tasks[index].title),
                trailing: IconButton(
                  icon: Icon(Icons.delete),
                  onPressed: () =>
                      taskProvider.deleteTask(taskProvider.tasks[index].id),
                ),
              );
            },
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Row(
                children: [
                  Text(
                    "List tasks",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  Spacer(),
                  AddTaskWidget(),
                  IconButton(onPressed: () {}, icon: Icon(Icons.filter_list)),
                ],
              ),

              // list tasks
              _buildTasks(),
            ],
          ),
        ),
      ),
    );
  }
}
