import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';

import 'package:forms_app/infrastructure/inputs/inputs.dart';

part 'register_state.dart';

class RegisterFormCubit extends Cubit<RegisterFormState> {
  RegisterFormCubit() : super(const RegisterFormState());

  void onSubmit() async {
    emit(
      state.copyWith(
        status: FormStatus.validating,
        username: UsernameInput.dirty(state.username.value),
        email: EmailInput.dirty(state.email.value),
        password: PasswordInput.dirty(state.password.value),
        isValid: Formz.validate([state.username, state.email, state.password]),
      ),
    );

    print('Submitting form');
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
    final username = UsernameInput.dirty(value);
    final newState = state.copyWith(username: username, isValid: Formz.validate([username, state.email, state.password]));
    emit(newState);
  }

  void emailChanged(String value) {
    final email = EmailInput.dirty(value);
    final newState = state.copyWith(email: email, isValid: Formz.validate([state.username, email, state.password]));
    emit(newState);
  }

  void passwordChanged(String value) {
    final password = PasswordInput.dirty(value);
    final newState = state.copyWith(password: password, isValid: Formz.validate([state.username, state.email, password]));
    emit(newState);
  }
}
