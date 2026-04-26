import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'register_state.dart';

class RegisterFormCubit extends Cubit<RegisterFormState> {
  RegisterFormCubit() : super(const RegisterFormState());

  void onSubmit() {
    print('Submitting form with username: ${state.username}, email: ${state.email}, password: ${state.password}');
    // if (state.username.isEmpty || state.email.isEmpty || state.password.isEmpty) {
    //   emit(state.copyWith(status: RegisterStatus.invalid));
    //   return;
    // }

    // emit(state.copyWith(status: RegisterStatus.submitting));

    // // Simula un proceso de registro
    // Future.delayed(const Duration(seconds: 2), () {
    //   // Aquí podrías agregar lógica real de registro, como una llamada a una API
    //   emit(state.copyWith(status: RegisterStatus.success));
    // });
  }

  void usernameChanged(String value) {
    final newState = state.copyWith(username: value);
    emit(newState.copyWith(username: value));
  }

  void emailChanged(String value) {
    final newState = state.copyWith(email: value);
    emit(newState.copyWith(email: value));
  }

  void passwordChanged(String value) {
    final newState = state.copyWith(password: value);
    emit(newState.copyWith(password: value));
  }
}
