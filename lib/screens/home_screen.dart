import 'package:flutter/material.dart';
import '../widgets/task_tile.dart';
import '../models/task_model.dart';
import 'add_edit_task_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Task> tasks = [
      Task(
        id: '1',
        title: 'Buy groceries',
        description: 'Milk, Bread, Eggs',
        dueDate: DateTime.now().add(const Duration(days: 1)),
        isCompleted: false,
        category: 'Shopping',
      ),
      Task(
        id: '2',
        title: 'Meeting with team',
        description: 'Discuss project roadmap',
        dueDate: DateTime.now().add(const Duration(days: 2)),
        isCompleted: true,
        category: 'Work',
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('My Tasks')),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) => TaskTile(
          task: tasks[index],
          onTap: () {
            // Navigate to detail screen
          },
          onToggleComplete: () {
            // Toggle completion logic
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddEditTaskScreen()),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
