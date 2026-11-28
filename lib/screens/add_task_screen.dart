
import 'package:flutter/material.dart';
import '../models/task_model.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key});

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _formKey = GlobalKey<FormState>();

  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  String category = 'Personal';
  String priority = 'Medium';

  DateTime dueDate = DateTime.now();

  Future<void> selectDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: dueDate,
      firstDate: DateTime.now(),
      lastDate: DateTime(2035),
    );

    if (selected != null) {
      setState(() {
        dueDate = selected;
      });
    }
  }

  void saveTask() {
    if (!_formKey.currentState!.validate()) return;

    final task = Task(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: titleController.text.trim(),
      description: descriptionController.text.trim(),
      category: category,
      priority: priority,
      dueDate: dueDate,
    );

    Navigator.pop(context, task);
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Add New Task'),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Form(
          key: _formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const Text('Task Title'),

              const SizedBox(height: 8),

              TextFormField(
                controller: titleController,
                decoration: const InputDecoration(
                  hintText: 'Enter task title',
                  prefixIcon: Icon(Icons.edit),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'Please enter task title';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              const Text('Description'),

              const SizedBox(height: 8),

              TextFormField(
                controller: descriptionController,
                maxLines: 3,
                decoration: const InputDecoration(
                  hintText: 'Enter description',
                ),
              ),

              const SizedBox(height: 20),

              const Text('Category'),

              const SizedBox(height: 8),

              DropdownButtonFormField<String>(
                value: category,
                decoration: const InputDecoration(),
                items: [
                  'Personal',
                  'Work',
                  'Study',
                  'Other',
                ].map((item) {
                  return DropdownMenuItem(
                    value: item,
                    child: Text(item),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => category = value);
                  }
                },
              ),

              const SizedBox(height: 20),

              const Text('Priority'),

              const SizedBox(height: 8),

              DropdownButtonFormField<String>(
                value: priority,
                decoration: const InputDecoration(),
                items: [
                  'Low',
                  'Medium',
                  'High',
                ].map((item) {
                  return DropdownMenuItem(
                    value: item,
                    child: Text(item),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => priority = value);
                  }
                },
              ),

              const SizedBox(height: 20),

              const Text('Due Date'),

              const SizedBox(height: 10),

              OutlinedButton.icon(
                onPressed: selectDate,
                icon: const Icon(Icons.calendar_month),
                label: Text(
                  '${dueDate.day}/${dueDate.month}/${dueDate.year}',
                ),
              ),

              const SizedBox(height: 35),

              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: saveTask,
                  icon: const Icon(Icons.save),
                  label: const Text('Save Task'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
