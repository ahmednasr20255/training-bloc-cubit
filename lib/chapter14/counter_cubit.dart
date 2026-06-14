import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'counter_state.dart';

class CounterCubit extends Cubit<CounterState> {
  /// Initialize with both counters at 0.
  CounterCubit() : super(const CounterState(counterA: 0, counterB: 0));

  /// Increments only Counter A.
  ///
  /// Uses copyWith to:
  /// - Update counterA with the new value
  /// - Keep counterB unchanged
  void incrementCounterA() {
    debugPrint('incrementCounterA called');
    emit(state.copyWith(counterA: state.counterA + 1));
  }

  /// Increments only Counter B.
  ///
  /// Uses copyWith to:
  /// - Update counterB with the new value
  /// - Keep counterA unchanged
  void incrementCounterB() {
    debugPrint('incrementCounterB called');
    emit(state.copyWith(counterB: state.counterB + 1));
  }
}
