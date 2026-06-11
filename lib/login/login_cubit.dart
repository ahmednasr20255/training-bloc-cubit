import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'login_state.dart';

/// Simple cubit that manages login states.
class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(const LoginInitial());

  /// Fake login function to demonstrate asynchronous state changes.
  Future<void> login({required String email, required String password}) async {
    emit(const LoginLoading());
    debugPrint('Loading emitted');

    // Simulate network latency.
    await Future<void>.delayed(const Duration(seconds: 2));

    final isSuccess = Random().nextBool();
    if (isSuccess) {
      emit(const LoginSuccess());
      debugPrint('Success emitted');
    } else {
      emit(const LoginFailure());
      debugPrint('Failure emitted');
    }
  }
}
