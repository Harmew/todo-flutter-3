import 'package:hive_flutter/hive_flutter.dart';

class TodoDatabase {
  // list of todo tasks
  List toDoList = [];

  // reference
  final _myBox = Hive.box('my-tasks');

  // run this method if this is the 1st time ever opening this app
  void createInitialData() {
    toDoList = [
      ["Make tutorial", false],
      ["Do exercises", false],
    ];
  }

  // load the data from database
  void loadData() async {
    toDoList = _myBox.get('list');
  }

  // update the database
  void updateData() {
    _myBox.put('list', toDoList);
  }
}
