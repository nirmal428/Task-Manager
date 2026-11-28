
import 'package:flutter/material.dart';
import '../models/task_model.dart';
import '../widgets/task_card.dart';

class TasksScreen extends StatefulWidget {
  final List<Task> tasks;
  final Function(Task) onToggle;
  final Function(String) onDelete;

  const TasksScreen({
    super.key,
    required this.tasks,
    required this.onToggle,
    required this.onDelete,
  });

  @override
  State<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  String filter = 'All';
  String search = '';

  @override
  Widget build(BuildContext context) {
    final filteredTasks = widget.tasks.where((task) {
      final matchesFilter =
          filter == 'All' ||
          (filter == 'Pending' && !task.isCompleted) ||
          (filter == 'Completed' && task.isCompleted);

      final matchesSearch = task.title
          .toLowerCase()
          .contains(search.toLowerCase());

      return matchesFilter && matchesSearch;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('All Tasks'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            TextField(
              decoration: const InputDecoration(
                hintText: 'Search tasks...',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (value) {
                setState(() => search = value);
              },
            ),

            const SizedBox(height: 15),

            Wrap(
              spacing: 8,
              children: ['All', 'Pending', 'Completed'].map((item) {
                return ChoiceChip(
                  label: Text(item),
                  selected: filter == item,
                  onSelected: (_) {
                    setState(() => filter = item);
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 15),

            Expanded(
              child: filteredTasks.isEmpty
                  ? const Center(
                      child: Text('No tasks found'),
                    )
                  : ListView.builder(
                      itemCount: filteredTasks.length,
                      itemBuilder: (context, index) {
                        final task = filteredTasks[index];

                        return TaskCard(
                          task: task,
                          onToggle: () => widget.onToggle(task),
                          onDelete: () => widget.onDelete(task.id),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
