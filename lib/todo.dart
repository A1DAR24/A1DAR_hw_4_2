import 'package:equatable/equatable.dart';

class Todo extends Equatable {
  String title;
  String desc;

  Todo({required this.title, required this.desc});
  
  @override
  List<Object?> get props => [title, desc];
}