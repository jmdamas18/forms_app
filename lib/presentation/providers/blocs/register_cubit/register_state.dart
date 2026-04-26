part of 'register_cubit.dart';

enum RegisterStatus { invalid, valid, submitting, success, failure }

class RegisterFormState extends Equatable {
  final RegisterStatus status;
  final String username;
  final String email;
  final String password;

  const RegisterFormState({this.status = RegisterStatus.invalid, this.username = '', this.email = '', this.password = ''});

  RegisterFormState copyWith({RegisterStatus? status, String? username, String? email, String? password}) {
    return RegisterFormState(status: status ?? this.status, username: username ?? this.username, email: email ?? this.email, password: password ?? this.password);
  }

  @override
  List<Object> get props => [status, username, email, password];
}
