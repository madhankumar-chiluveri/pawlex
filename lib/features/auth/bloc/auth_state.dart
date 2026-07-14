import '../models/user_model.dart';

abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthUnauthenticated extends AuthState {}

class AuthCodeSent extends AuthState {
  final String phone;
  AuthCodeSent(this.phone);
}

class AuthLoading extends AuthState {}

class AuthNeedsRegistration extends AuthState {
  final String phone;
  AuthNeedsRegistration(this.phone);
}

class AuthAuthenticated extends AuthState {
  final UserProfile user;
  final PawlexRole activeRole;

  AuthAuthenticated({
    required this.user,
    required this.activeRole,
  });
}
