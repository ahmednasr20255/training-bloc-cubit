import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'task_model.dart';

// TaskState wraps the list of tasks and makes state transitions easier to extend later.
// This is preferred over a raw List<TaskModel> because it keeps the Cubit state
// explicit, immutable, and ready for additional fields without breaking callers.
class TaskState extends Equatable {
  final List<TaskModel> tasks;

  const TaskState({this.tasks = const []});

  TaskState copyWith({List<TaskModel>? tasks}) {
    return TaskState(tasks: tasks ?? this.tasks);
  }

  @override
  List<Object?> get props => [tasks];
}

class TaskCubit extends Cubit<TaskState> {
  TaskCubit() : super(const TaskState(tasks: []));

  // Add a new task. We never mutate the existing state list directly.
  // Instead we create a new list (using the spread operator) and emit a new state.
  void addTask(String title) {
    final task = TaskModel(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
    );

    final newTasks = [...state.tasks, task];
    emit(state.copyWith(tasks: newTasks));
  }

  // Delete by id. We build a new task list filtered without the deleted task.
  void deleteTask(String id) {
    final newTasks = state.tasks.where((t) => t.id != id).toList();
    emit(state.copyWith(tasks: newTasks));
  }

  // Toggle completion. We use copyWith to create a new TaskModel instead of mutating it.
  void toggleTask(String id) {
    final newTasks = state.tasks.map((t) {
      if (t.id != id) return t;
      return t.copyWith(isCompleted: !t.isCompleted);
    }).toList();

    emit(state.copyWith(tasks: newTasks));
  }
}
