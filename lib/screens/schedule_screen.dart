import 'package:flutter/material.dart';
import '../models/task_model.dart';

class ScheduleScreen extends StatelessWidget {
  final List<Task> tasks;

  ScheduleScreen({required this.tasks});

  @override
  Widget build(BuildContext context) {
    DateTime now = DateTime.now();

    List<Task> todayTasks = tasks.where((task) {
      return task.dateTime.year == now.year &&
          task.dateTime.month == now.month &&
          task.dateTime.day == now.day;
    }).toList();

    List<Task> upcomingTasks = tasks.where((task) {
      return task.dateTime.isAfter(now);
    }).toList();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text("Schedule"),
          bottom: TabBar(
            tabs: [
              Tab(text: "Today"),
              Tab(text: "Upcoming"),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            buildList(todayTasks),
            buildList(upcomingTasks),
          ],
        ),
      ),
    );
  }

  Widget buildList(List<Task> list) {
    if (list.isEmpty) {
      return Center(child: Text("No Tasks"));
    }

    return ListView.builder(
      itemCount: list.length,
      itemBuilder: (_, index) {
        return ListTile(
          title: Text(list[index].title),
          subtitle: Text(list[index].dateTime.toString()),
        );
      },
    );
  }
}