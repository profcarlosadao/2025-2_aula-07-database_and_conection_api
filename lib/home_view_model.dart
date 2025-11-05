import 'package:aula_database_and_api/todo.dart';
import 'package:flutter/material.dart';
import 'database_service.dart';

class HomeViewModel extends ChangeNotifier {
  final DataBaseService _dataBaseService;
  List<Todo> todos = [];

  HomeViewModel(this._dataBaseService);

  void add(String value) {
    final todo = Todo(title: value);
    _dataBaseService.insertTodo(todo);
    fetchTodo();
  }

  void fetchTodo() async {
    todos = await _dataBaseService.listTodo();
    notifyListeners();
  }

  void update(Todo value) async {
    await _dataBaseService.updateTodo(value);
    fetchTodo();
  }

  void remove(Todo value) async {
     await _dataBaseService.deleteTodo(value);
    notifyListeners();
    fetchTodo();
  }
}
