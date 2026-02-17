import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lesson_4_2/bloc/todo_bloc.dart';

class HomePage extends StatelessWidget {

  void _showDiolog(BuildContext context){
    final titleController = TextEditingController();
    final descriptionController = TextEditingController();

    showDialog(
      context: context, 
      builder: (dialogContext) => AlertDialog(
        title: Text('Новая Заметка'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(labelText: 'Название'),
            ),
            TextField(
              controller: descriptionController,
              decoration: InputDecoration(labelText: 'Описание'),
            )
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(dialogContext), child: Text('Отмена')),
          TextButton(onPressed: (){
            if(titleController.text.isNotEmpty){
              context.read<TodoBloc>().add(AddTodo(titleController.text, descriptionController.text));
              Navigator.pop(dialogContext);
            }
          },
          child: Text('Создать'))
        ],
      )
      );
  }
  
  @override
  Widget build(BuildContext context) {
    // МЕНЯЕМ HomeCubit на HomeBloc
    return Scaffold(
      appBar: AppBar(title: Text('TODO')),
      body: BlocBuilder<TodoBloc, TodoState>(
        builder: (context, state) {
          if (state.todos.isEmpty) {
            return Center(child: Text('Список пуст'));
          }
          return ListView.builder(
            itemCount: state.todos.length,
            itemBuilder: (context, index) {
              final item = state.todos[index];
              return ListTile(
                title: Text(item.title),
                subtitle: Text(item.desc),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showDiolog(context),
        child: Icon(Icons.add),
      ),
    );
  }
}
