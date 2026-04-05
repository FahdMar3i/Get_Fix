import 'package:get_fix/core/enums/user_role.dart';

abstract class LoginState {}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {
  final String message;
  final UserRole role;

  LoginSuccess(this.message, this.role);
}

class LoginFailure extends LoginState {
  final String errMessage;
  LoginFailure(this.errMessage);
}

class LoginPasswordVisibilityChanged extends LoginState {
  final bool isVisible;
  LoginPasswordVisibilityChanged(this.isVisible);
}
