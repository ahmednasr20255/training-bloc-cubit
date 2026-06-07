import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'todo/task_cubit.dart';
import 'todo/todo_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Counter Cubit Training',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      // Provide the TaskCubit above the TodoPage so the UI can access it.
      home: BlocProvider(create: (_) => TaskCubit(), child: const TodoPage()),
    );
  }
}
