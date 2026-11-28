
import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  final VoidCallback onClearTasks;

  const SettingsScreen({
    super.key,
    required this.onClearTasks,
  });

  Future<void> confirmClear(BuildContext context) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear all tasks?'),
        content: const Text(
          'This will permanently delete all saved tasks.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete All'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      onClearTasks();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [

            const CircleAvatar(
              radius: 40,
              backgroundColor: Colors.cyan,
              child: Icon(
                Icons.task_alt,
                size: 45,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'Task Manager',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 30),

            Card(
              child: ListTile(
                leading: const Icon(Icons.info_outline),
                title: const Text('About Application'),
                subtitle: const Text('Flutter Task Manager v1.0'),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.delete_forever,
                  color: Colors.redAccent,
                ),
                title: const Text('Clear All Tasks'),
                subtitle: const Text('Delete all stored tasks'),
                onTap: () => confirmClear(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
