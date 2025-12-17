
import 'package:flutter/material.dart';
import 'package:myapp/app/models/task.dart';

class TaskManagementScreen extends StatefulWidget {
  const TaskManagementScreen({super.key});

  @override
  State<TaskManagementScreen> createState() => _TaskManagementScreenState();
}

class _TaskManagementScreenState extends State<TaskManagementScreen> {
  final List<Task> _tasks = [
    Task(id: '1', title: 'Complete Flutter UI', description: 'Finish all screens', deadline: DateTime.now(), priority: TaskPriority.high),
    Task(id: '2', title: 'Write documentation', description: 'Blueprint.md', deadline: DateTime.now().add(const Duration(days: 1)), isCompleted: true),
    Task(id: '3', title: 'Deploy to Firebase', description: 'Final step', deadline: DateTime.now().add(const Duration(days: 2))),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tasks'),
      ),
      body: ListView.builder(
        itemCount: _tasks.length,
        itemBuilder: (context, index) {
          final task = _tasks[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              title: Text(task.title, style: TextStyle(decoration: task.isCompleted ? TextDecoration.lineThrough : TextDecoration.none)),
              subtitle: Text(task.description),
              leading: Checkbox(
                value: task.isCompleted,
                onChanged: (value) {
                  setState(() {
                    task.isCompleted = value!;
                  });
                },
              ),
              trailing: Text(task.priority.name.toUpperCase()),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // TODO: Add new task
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
