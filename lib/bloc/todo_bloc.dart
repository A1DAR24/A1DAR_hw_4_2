import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lesson_4_2/todo.dart';

part 'todo_event.dart';
part 'todo_state.dart';


class TodoBloc extends Bloc<TodoEvent, TodoState> {
  TodoBloc() : super(TodoInitial()){
    on<AddTodo>((event, emit ){
      final newTodo = Todo(title: event.title, desc: event.desc);
      emit(TodoState(todos: List.from(state.todos)..add(newTodo)));
    });
  }
}