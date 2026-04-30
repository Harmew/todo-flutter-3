import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:todo/data/database.dart';

// Util
import '/util/todo_tile.dart';
import '/util/dialog_box.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Reference the hive box
  final Box _myBox = Hive.box('my-tasks');
  TodoDatabase db = TodoDatabase();

  @override
  void initState() {
    super.initState();

    // if this is the 1st time ever opening the app, then create default data
    if (_myBox.get("list") == null) {
      db.createInitialData();
    } else {
      // there is existing data, load it
      db.loadData();
    }

    super.initState();
  }

  // Controller
  final TextEditingController _controller = TextEditingController();

  // checkbox was tapped
  void _checkBoxChanged(bool? value, int index) {
    setState(() {
      db.toDoList[index][1] = !db.toDoList[index][1];
    });
    db.updateData();
  }

  // save new task
  void saveNewTask() {
    String newTask = _controller.text;

    setState(() {
      db.toDoList.add([newTask, false]);
    });

    _controller.clear();
    Navigator.of(context).pop();
    db.updateData();
  }

  // create a new task
  void _createNewTask() {
    showDialog(
      context: context,
      builder: (context) {
        return DialogBox(
          controller: _controller,
          onSave: saveNewTask,
          onCancel: () => Navigator.of(context).pop(),
        );
      },
    );
  }

  // delete task
  void _deleteTask(int index) {
    setState(() {
      db.toDoList.removeAt(index);
    });
    db.updateData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("My Tasks", style: TextStyle(color: Colors.black)),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _createNewTask,
        shape: const CircleBorder(),
        foregroundColor: Colors.black,
        backgroundColor: Colors.white,
        elevation: 1,
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: db.toDoList.isEmpty
            ? Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 20),
                child: const Text(
                  "No tasks yet",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              )
            : ListView.separated(
                itemCount: db.toDoList.length,
                separatorBuilder: (context, index) =>
                    const SizedBox(height: 16),
                padding: const EdgeInsets.symmetric(vertical: 20),
                itemBuilder: (context, index) {
                  return TodoTile(
                    taskName: db.toDoList[index][0],
                    taskCompleted: db.toDoList[index][1],
                    onChanged: (value) => _checkBoxChanged(value, index),
                    onDelete: (context) => _deleteTask(index),
                  );
                },
              ),
      ),
    );
  }
}
