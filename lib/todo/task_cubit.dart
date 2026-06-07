import 'package:flutter_bloc/flutter_bloc.dart';
import 'task_model.dart';

class TaskCubit extends Cubit<List<TaskModel>> {
  TaskCubit() : super([]);

  // Add a new task. We never mutate the existing state list directly.
  // Instead we create a new list (using the spread operator) and emit it.
  void addTask(String title) {
    final task = TaskModel(
      id: DateTime.now().microsecondsSinceEpoch.toString(),
      title: title,
    );

    // Create a new list from the old state plus the new task.
    final newList = [...state, task];

    // emit notifies listeners (UI) about the updated state.
    emit(newList);
  }

  // Delete by id. We build a new list filtered without the deleted task.
  void deleteTask(String id) {
    final newList = state.where((t) => t.id != id).toList();
    emit(newList);
  }

  // Toggle completion. We use copyWith to create a modified TaskModel
  // rather than mutating its fields.
  void toggleTask(String id) {
    final newList = state.map((t) {
      if (t.id != id) return t;
      // copyWith creates a new TaskModel with the changed isCompleted value.
      return t.copyWith(isCompleted: !t.isCompleted);
    }).toList();

    emit(newList);
  }
}
