

abstract class LoginState {}

class LoginInitial extends LoginState {}

class LoginLoading extends LoginState {}

class LoginSucess extends LoginState {
  final String message;
  LoginSucess(this.message);
}

class LoginFailure extends LoginState {
  final String error;
  LoginFailure(this.error);
}
