import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'todo_screen.dart';

class CounterScreen extends StatefulWidget {

  @override
  _CounterScreenState createState() => _CounterScreenState();
}

class _CounterScreenState extends State<CounterScreen> {

  int counter = 0;

  @override
  void initState() {
    super.initState();
    loadCounter();
  }

  // Load saved counter
  Future<void> loadCounter() async {

    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    setState(() {
      counter = prefs.getInt('counter') ?? 0;
    });
  }

  // Save counter
  Future<void> saveCounter() async {

    SharedPreferences prefs =
    await SharedPreferences.getInstance();

    prefs.setInt('counter', counter);
  }

  // Increase counter
  void incrementCounter() {

    setState(() {
      counter++;
    });

    saveCounter();
  }

  // Decrease counter
  void decrementCounter() {

    setState(() {
      counter--;
    });

    saveCounter();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("Counter App"),
        backgroundColor: Colors.blue,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            Text(
              "Counter Value",
              style: TextStyle(
                fontSize: 24,
              ),
            ),

            SizedBox(height: 20),

            Text(
              "$counter",
              style: TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.bold,
              ),
            ),

            SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [

                ElevatedButton(
                  onPressed: decrementCounter,
                  child: Text("-"),
                ),

                SizedBox(width: 20),

                ElevatedButton(
                  onPressed: incrementCounter,
                  child: Text("+"),
                ),
              ],
            ),

            SizedBox(height: 40),

            ElevatedButton(
              onPressed: () {

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TodoScreen(),
                  ),
                );
              },

              child: Text("Open To-Do App"),
            ),
          ],
        ),
      ),
    );
  }
}