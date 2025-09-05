import 'dart:convert';
import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/todo_model.dart';

class TodoProvider extends ChangeNotifier {
  //list of todo
  List<TodoModel> _todos = [];

  List<TodoModel> get todos => _todos;

  TodoProvider() {
    loadTodoListData();
  }

  //add a todo list
  void addTodoListData(String title) {
    _todos.add(TodoModel(title: title));
    saveTodoListData();
    notifyListeners();
  }

  // check stuatus and toggle
  void toggleTodoListData(int index) {
    _todos[index].isDone = !_todos[index].isDone;
    log(
      'Toggled todo: ${_todos[index].title}, has been done: ${_todos[index].isDone}',
    );
    saveTodoListData();
    notifyListeners();
  }

  //deleting the todo
  void deleteTodo(int index) {
    log('Deleted todo: ${_todos[index].title}');
    _todos.removeAt(index);
    saveTodoListData();
    notifyListeners();
  }

  // shared prefence to stor the list locally
  Future<void> saveTodoListData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> todoList =
        _todos.map((todo) => json.encode(todo.toMap())).toList();
    await prefs.setStringList('todos', todoList);
    log('Data saved. Total: ${_todos.length}');
  }

  // load the shared prefence data
  Future<void> loadTodoListData() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String>? todoList = prefs.getStringList('todos');
    if (todoList != null) {
      _todos =
          todoList.map((todo) => TodoModel.fromMap(json.decode(todo))).toList();
      notifyListeners();
    } else {
      log('No todo data  found in storage.');
    }
  }
}
