part of 'todo_bloc.dart';

class TodoState {
  TodoState({this.todos = const []});

  List<Todo> todos;

  @override
  List<Object?> get props => [todos];
}

class TodoInitial extends TodoState{

  @override
  List<Object> get props => [];
}
