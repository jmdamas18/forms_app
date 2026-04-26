import 'package:formz/formz.dart';
import 'package:email_validator/email_validator.dart';

// Define input validation errors
enum EmailInputError { empty, invalid }

// Extend FormzInput and provide the input type and error type.
class EmailInput extends FormzInput<String, EmailInputError> {
  // Call super.pure to represent an unmodified form input.
  const EmailInput.pure() : super.pure('');

  // Call super.dirty to represent a modified form input.
  const EmailInput.dirty(super.value) : super.dirty();

  String? get errorMessage {
    if (isPure || isValid) return null;

    return switch (displayError) {
      EmailInputError.empty => 'Email cannot be empty',
      EmailInputError.invalid => 'Invalid email format',
      null => null,
    };
  }

  // Override validator to handle validating a given input value.
  @override
  EmailInputError? validator(String value) {
    if (value.isEmpty || value.trim().isEmpty) return EmailInputError.empty;
    if (!EmailValidator.validate(value)) return EmailInputError.invalid;
    return null;
  }
}
