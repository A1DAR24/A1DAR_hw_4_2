part of 'todo_bloc.dart';

class TodoEvent {
  
}

class AddTodo extends TodoEvent{
  final String title;
  final String desc;
  AddTodo(this.title, this.desc);
}