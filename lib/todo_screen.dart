import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class TodoScreen extends StatefulWidget {

  @override
  _TodoScreenState createState() => _TodoScreenState();
}

class _TodoScreenState extends State<TodoScreen> {

  List<String> tasks = [];

  TextEditingController taskController =
  TextEditingController();

  @override
  void initState() {
    super.initState();
    loadTasks();
  }

  // Load tasks
  Future<void> loadTasks() async {

    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    String? taskData = prefs.getString('tasks');

    if (taskData != null) {

      setState(() {
        tasks = List<String>.from(
          jsonDecode(taskData),
        );
      });
    }
  }

  // Save tasks
  Future<void> saveTasks() async {

    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    prefs.setString(
      'tasks',
      jsonEncode(tasks),
    );
  }

  // Add task
  void addTask() {

    String task = taskController.text.trim();

    if (task.isNotEmpty) {

      setState(() {
        tasks.add(task);
      });

      taskController.clear();

      saveTasks();
    }
  }

  // Delete task
  void deleteTask(int index) {

    setState(() {
      tasks.removeAt(index);
    });

    saveTasks();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("To-Do List"),
        backgroundColor: Colors.green,
      ),

      body: Padding(
        padding: EdgeInsets.all(16),

        child: Column(

          children: [

            Row(

              children: [

                Expanded(
                  child: TextField(
                    controller: taskController,

                    decoration: InputDecoration(
                      hintText: "Enter Task",
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),

                SizedBox(width: 10),

                ElevatedButton(
                  onPressed: addTask,
                  child: Text("Add"),
                ),
              ],
            ),

            SizedBox(height: 20),

            Expanded(
              child: ListView.builder(

                itemCount: tasks.length,

                itemBuilder: (context, index) {

                  return Card(

                    child: ListTile(

                      title: Text(tasks[index]),

                      trailing: IconButton(
                        icon: Icon(Icons.delete),

                        onPressed: () {
                          deleteTask(index);
                        },
                      ),
                    ),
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