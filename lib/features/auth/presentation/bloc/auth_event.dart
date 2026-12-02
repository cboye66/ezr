part of 'auth_bloc.dart';

@immutable
sealed class AuthEvent {}

final class AuthSignUp extends AuthEvent {
  final String email;
  final String username;
  final String password;
  AuthSignUp({required this.email, required this.username, required this.password});
}

final class AuthOTPVerifySignup extends AuthEvent {
  final String email;
  final String otpCode;
  AuthOTPVerifySignup({required this.email, required this.otpCode});
}

final class AuthOTPVerifyForgotPassword extends AuthEvent {
  final String email;
  final String otpCode;
  AuthOTPVerifyForgotPassword({required this.email, required this.otpCode});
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

final class AuthSignInWithGoogle extends AuthEvent {}

final class AuthBiometricApproved extends AuthEvent {
  final UserEntity user;
  AuthBiometricApproved(this.user);
}

/// Dispatched from the login screen biometric button.
/// Verifies an existing Supabase session exists, then challenges the user
/// biometrically before granting access — prevents silent session restore.
final class AuthBiometricSignIn extends AuthEvent {}

final class AppStarted extends AuthEvent {}

final class AuthCurrentUser extends AuthEvent {}

final class AuthSignOut extends AuthEvent {}

final class AuthDeleteAccount extends AuthEvent {}