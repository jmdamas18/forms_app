import 'package:formz/formz.dart';

// Define input validation errors
enum PasswordInputError { empty, invalid }

// Extend FormzInput and provide the input type and error type.
class PasswordInput extends FormzInput<String, PasswordInputError> {
  // Call super.pure to represent an unmodified form input.
  const PasswordInput.pure() : super.pure('');

  // Call super.dirty to represent a modified form input.
  const PasswordInput.dirty(super.value) : super.dirty();

  String? get errorMessage {
    if (isPure || isValid) return null;

    return switch (displayError) {
      PasswordInputError.empty => 'Password cannot be empty',
      PasswordInputError.invalid => 'Password must be at least 6 characters',
      null => null,
    };
  }

  // Override validator to handle validating a given input value.
  @override
  PasswordInputError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return PasswordInputError.empty;
    if (value.length < 6) return PasswordInputError.invalid;
    return null;
  }
}
