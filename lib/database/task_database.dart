
import 'package:hive/hive.dart';
import '../models/task_model.dart';

class TaskDatabase {
  static const String boxName = 'tasks';

  // Get the Hive box.
  static Box get box => Hive.box(boxName);

  // Save a new task.
  static Future<void> addTask(Task task) async {
    await box.put(task.id, task.toMap());
  }

  // Get all tasks.
  static List<Task> getTasks() {
    return box.values
        .map((item) => Task.fromMap(item))
        .toList();
  }

  // Update a task.
  static Future<void> updateTask(Task task) async {
    await box.put(task.id, task.toMap());
  }

  // Delete a task.
  static Future<void> deleteTask(String id) async {
    await box.delete(id);
  }

  // Delete all tasks.
  static Future<void> clearTasks() async {
    await box.clear();
  }
}
