import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppBlocObserver extends BlocObserver {
  @override
  void onCreate(BlocBase bloc) {
    super.onCreate(bloc);
    debugPrint('BlocObserver: ${bloc.runtimeType} created');
  }

  @override
  void onChange(BlocBase bloc, Change change) {
    super.onChange(bloc, change);
    debugPrint(
      'BlocObserver: ${bloc.runtimeType} change\n'
      '  currentState: ${change.currentState}\n'
      '  nextState: ${change.nextState}',
    );
  }

  @override
  void onClose(BlocBase bloc) {
    super.onClose(bloc);
    debugPrint('BlocObserver: ${bloc.runtimeType} closed');
  }

  @override
  void onError(BlocBase bloc, Object error, StackTrace stackTrace) {
    super.onError(bloc, error, stackTrace);
    debugPrint(
      'BlocObserver: ${bloc.runtimeType} error\n'
      '  error: $error\n'
      '  stackTrace: $stackTrace',
    );
  }
}
