import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'counter_cubit.dart';
import 'counter_state.dart';

class MultiCounterPage extends StatelessWidget {
  const MultiCounterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Chapter 14: Multiple States & BlocSelector'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 30),
            // Counter A Section - Uses BlocSelector
            _buildCounterASection(),
            const SizedBox(height: 60),
            // Counter B Section - Uses BlocSelector
            _buildCounterBSection(),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _buildCounterASection() {
    return BlocSelector<CounterCubit, CounterState, int>(
      selector: (state) => state.counterA,

      /// The builder receives the extracted value (just the int, not the full state).
      builder: (context, counterA) {
        debugPrint('Counter A rebuilt');
        return Column(
          children: [
            const Text(
              'Counter A',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text(
              '$counterA',
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                context.read<CounterCubit>().incrementCounterA();
              },
              child: const Text('Increment A'),
            ),
          ],
        );
      },
    );
  }

  /// Builds the Counter B section using BlocSelector.
  ///
  /// `BlocSelector&lt;CounterCubit, CounterState, int&gt;(
  ///   selector: (state) =&gt; state.counterB,
  ///   builder: (context, counterB) =&gt; ...
  /// )`
  ///
  /// Explanation:
  /// - selector: Extracts ONLY the counterB value from state
  /// - builder: Called when counterB changes
  /// - This widget rebuilds ONLY when state.counterB changes
  /// - state.counterA changes are ignored
  Widget _buildCounterBSection() {
    return BlocSelector<CounterCubit, CounterState, int>(
      /// The selector function extracts the value we care about.
      /// BlocSelector will only rebuild when this extracted value changes.
      selector: (state) => state.counterB,

      /// The builder receives the extracted value (just the int, not the full state).
      builder: (context, counterB) {
        debugPrint('Counter B rebuilt');
        return Column(
          children: [
            const Text(
              'Counter B',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Text(
              '$counterB',
              style: const TextStyle(fontSize: 48, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                context.read<CounterCubit>().incrementCounterB();
              },
              child: const Text('Increment B'),
            ),
          ],
        );
      },
    );
  }
}
