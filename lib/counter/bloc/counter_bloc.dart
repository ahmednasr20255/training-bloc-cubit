import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/counter_state.dart';
import 'counter_event.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(const CounterInitial(counter: 0)) {
    on<CounterIncrementEvent>(_onIncrement);
    on<CounterDecrementEvent>(_onDecrement);
  }

  void _onIncrement(
    CounterIncrementEvent event,
    Emitter<CounterState> emit,
  ) {
    emit(CounterValueChanged(counter: state.counter + 1));
  }

  void _onDecrement(
    CounterDecrementEvent event,
    Emitter<CounterState> emit,
  ) {
    emit(CounterValueChanged(counter: state.counter - 1));
  }
}
