part of 'auth_bloc.dart';

@immutable
sealed class AuthEvent {}

final class AuthSignUp extends AuthEvent {
  final String email;
  final String username;
  final String password;
  AuthSignUp({required this.email, required this.username, required this.password});
}

final class AuthOTPVerify extends AuthEvent {
  final String email;
  final String otpCode;
  AuthOTPVerify({required this.email, required this.otpCode});
}

final class AuthForgotPassword extends AuthEvent {
  final String email;
  AuthForgotPassword({required this.email});
}

final class AuthUpdatePassword extends AuthEvent {
  final String password;
  AuthUpdatePassword({required this.password});
}

final class AuthSignIn extends AuthEvent {
  final String email;
  final String password;
  AuthSignIn({required this.email, required this.password});
}

final class AppStarted extends AuthEvent {}

final class AuthCurrentUser extends AuthEvent {}

final class AuthSignOut extends AuthEvent {}