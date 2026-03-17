part of 'auth_cubit.dart';

sealed class AuthState {}

final class AuthInitial extends AuthState {}

final class AuthLoading extends AuthState {}

final class SignupSuccess extends AuthState {
  final String uid;
  final String email;
  final String name;

  SignupSuccess({required this.uid, required this.email, required this.name});
}

final class LoginSuccess extends AuthState {
  final String uid;
  final String email;
  final String name;

  LoginSuccess({required this.uid, required this.email, required this.name});
}

final class AuthLoggedOut extends AuthState {}

final class AuthError extends AuthState {
  final String errorMessage;
  AuthError(this.errorMessage);
}
