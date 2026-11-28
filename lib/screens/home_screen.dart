
import 'package:flutter/material.dart';

import '../models/task_model.dart';
import '../database/task_database.dart';
import '../widgets/task_card.dart';
import '../widgets/stat_card.dart';

import 'add_task_screen.dart';
import 'tasks_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  List<Task> tasks = [];

  @override
  void initState() {
    super.initState();
    loadTasks();
  }

  void loadTasks() {
    setState(() {
      tasks = TaskDatabase.getTasks();
    });
  }

  Future<void> addTask() async {
    final result = await Navigator.push<Task>(
      context,
      MaterialPageRoute(
        builder: (_) => const AddTaskScreen(),
      ),
    );

    if (result != null) {
      await TaskDatabase.addTask(result);
      loadTasks();
    }
  }

  Future<void> toggleTask(Task task) async {
    task.isCompleted = !task.isCompleted;

    await TaskDatabase.updateTask(task);
    loadTasks();
  }

  Future<void> deleteTask(String id) async {
    await TaskDatabase.deleteTask(id);
    loadTasks();
  }

  Future<void> clearTasks() async {
    await TaskDatabase.clearTasks();
    loadTasks();
  }

  @override
  Widget build(BuildContext context) {
    final completed = tasks.where((t) => t.isCompleted).length;
    final pending = tasks.length - completed;

    final pages = [
      buildDashboard(completed, pending),

      TasksScreen(
        tasks: tasks,
        onToggle: toggleTask,
        onDelete: deleteTask,
      ),

      SettingsScreen(
        onClearTasks: clearTasks,
      ),
    ];

    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: pages,
      ),

      floatingActionButton: selectedIndex != 2
          ? FloatingActionButton(
              onPressed: addTask,
              backgroundColor: Colors.cyan,
              child: const Icon(
                Icons.add,
                color: Colors.black,
              ),
            )
          : null,

      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,

        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },

        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard_outlined),
            selectedIcon: Icon(Icons.dashboard),
            label: 'Home',
          ),

          NavigationDestination(
            icon: Icon(Icons.task_outlined),
            selectedIcon: Icon(Icons.task),
            label: 'Tasks',
          ),

          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            label: 'Settings',
          ),
        ],
      ),
    );
  }

  Widget buildDashboard(int completed, int pending) {
    final recentTasks = tasks.reversed.take(5).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Task Manager',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.account_circle, size: 30),
          ),
        ],
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              'Hello, Welcome Back!',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'Manage your daily tasks efficiently.',
              style: TextStyle(color: Colors.white60),
            ),

            const SizedBox(height: 25),

            const Text(
              'Overview',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                StatCard(
                  title: 'Total Tasks',
                  count: tasks.length,
                  icon: Icons.list_alt,
                  color: Colors.cyan,
                ),

                StatCard(
                  title: 'Pending',
                  count: pending,
                  icon: Icons.pending_actions,
                  color: Colors.orange,
                ),

                StatCard(
                  title: 'Completed',
                  count: completed,
                  icon: Icons.check_circle,
                  color: Colors.green,
                ),
              ],
            ),

            const SizedBox(height: 25),

            const Text(
              'Recent Tasks',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            if (recentTasks.isEmpty)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(35),
                  child: Column(
                    children: [
                      Icon(
                        Icons.task_alt,
                        size: 55,
                        color: Colors.cyan,
                      ),
                      SizedBox(height: 12),
                      Text('No tasks yet!'),
                      Text(
                        'Tap + to create your first task.',
                        style: TextStyle(color: Colors.white60),
                      ),
                    ],
                  ),
                ),
              )
            else
              ...recentTasks.map((task) {
                return TaskCard(
                  task: task,
                  onToggle: () => toggleTask(task),
                  onDelete: () => deleteTask(task.id),
                );
              }),
          ],
        ),
      ),
    );
  }
}
