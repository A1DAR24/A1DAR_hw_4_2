import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lesson_4_2/bloc/todo_bloc.dart';
import 'package:lesson_4_2/home/home_page.dart';

void main() {
  runApp(
    BlocProvider(
      create: (context) => TodoBloc(),
      child: MaterialApp(home: HomePage()),
    ),
  );
}
