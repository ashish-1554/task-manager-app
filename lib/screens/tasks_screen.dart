import 'package:flutter/material.dart';
import '../models/task_model.dart';

class TasksScreen extends StatefulWidget {
  final List<Task> tasks;

  TasksScreen({required this.tasks});

  @override
  _TasksScreenState createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  void addTask(String title, DateTime dateTime) {
    setState(() {
      widget.tasks.add(Task(title: title, dateTime: dateTime));
    });
  }

  void showAddTaskDialog() async {
    String input = "";
    DateTime selectedDate = DateTime.now();

    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text("Add Task"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              onChanged: (value) => input = value,
              decoration: InputDecoration(hintText: "Enter task"),
            ),
            ElevatedButton(
              onPressed: () async {
                DateTime? date = await showDatePicker(
                  context: context,
                  initialDate: DateTime.now(),
                  firstDate: DateTime(2023),
                  lastDate: DateTime(2100),
                );

                if (date != null) {
                  TimeOfDay? time = await showTimePicker(
                    context: context,
                    initialTime: TimeOfDay.now(),
                  );

                  if (time != null) {
                    selectedDate = DateTime(
                      date.year,
                      date.month,
                      date.day,
                      time.hour,
                      time.minute,
                    );
                  }
                }
              },
              child: Text("Pick Date & Time"),
            )
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              addTask(input, selectedDate);
              Navigator.pop(context);
            },
            child: Text("Add"),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Tasks")),
      body: ListView.builder(
        itemCount: widget.tasks.length,
        itemBuilder: (_, index) {
          final task = widget.tasks[index];

          return ListTile(
            title: Text(
              task.title,
              style: TextStyle(
                decoration:
                task.isDone ? TextDecoration.lineThrough : null,
              ),
            ),
            subtitle: Text(task.dateTime.toString()),
            onTap: () {
              setState(() {
                task.isDone = !task.isDone;
              });
            },
            onLongPress: () {
              setState(() {
                widget.tasks.removeAt(index);
              });
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: showAddTaskDialog,
        child: Icon(Icons.add),
      ),
    );
  }
}