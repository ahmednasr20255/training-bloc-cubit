import 'package:flutter_bloc/flutter_bloc.dart';

/// Educational demo: [Cubit] with a primitive [int] state (not a custom class).
class SimpleCounterCubit extends Cubit<int> {
  SimpleCounterCubit() : super(0);

  void increment() {
    emit(state + 1);
  }

  void decrement() {
    emit(state - 1);
  }
}
