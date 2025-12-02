abstract class LoginState {}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSuccess extends LoginState {}

class LoginError extends LoginState {
  final String message;
  LoginError(this.message);
}

class ResetPasswordLoading extends LoginState {}

class ResetPasswordSuccess extends LoginState {}

class ResetPasswordError extends LoginState {
  final String message;
  ResetPasswordError(this.message);
}

class LoginEmailLoading extends LoginState {}

class LoginEmailSuccess extends LoginState {}

class LoginEmailError extends LoginState {
  final String message;
  LoginEmailError(this.message);
}
