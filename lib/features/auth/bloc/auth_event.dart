import '../models/user_model.dart';

abstract class AuthEvent {}

class AuthSendOtp extends AuthEvent {
  final String phone;
  AuthSendOtp(this.phone);
}

class AuthVerifyOtp extends AuthEvent {
  final String code;
  AuthVerifyOtp(this.code);
}

class AuthRegisterUser extends AuthEvent {
  final String name;
  final String email;
  final PawlexRole role;

  AuthRegisterUser({
    required this.name,
    required this.email,
    required this.role,
  });
}

class AuthSwitchRole extends AuthEvent {
  final PawlexRole role;
  AuthSwitchRole(this.role);
}

class AuthLogout extends AuthEvent {}

class AuthCheckStatus extends AuthEvent {}

