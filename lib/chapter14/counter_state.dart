import 'package:equatable/equatable.dart';

class CounterState extends Equatable {
  /// The first counter value.
  final int counterA;

  /// The second counter value.
  final int counterB;

  const CounterState({required this.counterA, required this.counterB});

  CounterState copyWith({int? counterA, int? counterB}) {
    return CounterState(
      counterA: counterA ?? this.counterA,
      counterB: counterB ?? this.counterB,
    );
  }

  @override
  List<Object?> get props => [counterA, counterB];
}
