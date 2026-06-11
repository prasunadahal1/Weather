import 'package:flutter/material.dart';

class TaskProvider extends ChangeNotifier {
  List<Map<String, dynamic>> tasks = [
    {'title': 'Buy Milk','description':'add details'},
    {'title': 'Learn Flutter', 'description':'add details'},
    {'title': 'make todo app', 'description':'add details'},
  ];
  TextEditingController _controller = TextEditingController();
  TextEditingController get controller=> _controller;

  TextEditingController _descriptioncontroller= TextEditingController();
  TextEditingController get descriptioncontroller=>_descriptioncontroller;


  void updateTask(int index) {
    tasks[index]['title'] = controller.value.text;
    tasks[index]['description'] = descriptioncontroller.value.text;
    notifyListeners();
  }

  void addTask(String title,String description) {
    tasks.add({
      'title': title,
      'description':description,
      // 'isDone': false,
    });
    notifyListeners();
  }

  void deleteTask(int index) {
    tasks.removeAt(index);
    notifyListeners();
  }



}