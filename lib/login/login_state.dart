import 'package:equatable/equatable.dart';

/// Base state for the login flow.
abstract class LoginState extends Equatable {
  const LoginState();

  @override
  List<Object?> get props => [];
}

/// Initial state before the user taps the login button.
class LoginInitial extends LoginState {
  const LoginInitial();
}

/// State emitted while the fake login process is in progress.
class LoginLoading extends LoginState {
  const LoginLoading();
}

/// State emitted when login succeeds.
class LoginSuccess extends LoginState {
  const LoginSuccess();
}

/// State emitted when login fails.
class LoginFailure extends LoginState {
  const LoginFailure();
}
