abstract class CounterState {
  const CounterState({required this.counter});

  final int counter;
}

class CounterInitial extends CounterState {
  const CounterInitial({required super.counter});
}

class CounterValueChanged extends CounterState {
  const CounterValueChanged({required super.counter});
}
