import 'package:flutter/material.dart';
import 'package:email_validator/email_validator.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:forms_app/presentation/providers/blocs/blocs.dart';
import 'package:forms_app/presentation/widgets/widgets.dart';

class RegisterScreen extends StatelessWidget {
  static const String name = 'register-screen';

  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Register User')),
      body: BlocProvider(create: (context) => RegisterFormCubit(), child: const _RegisterView()),
    );
  }
}

class _RegisterView extends StatelessWidget {
  const _RegisterView();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: SingleChildScrollView(child: Column(children: const [FlutterLogo(size: 100), SizedBox(height: 20), _RegisterFormView(), SizedBox(height: 20)])),
      ),
    );
  }
}

class _RegisterFormView extends StatefulWidget {
  const _RegisterFormView();

  @override
  State<_RegisterFormView> createState() => _RegisterFormViewState();
}

class _RegisterFormViewState extends State<_RegisterFormView> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String? username = '';
  String? email = '';
  String? password = '';

  @override
  Widget build(BuildContext context) {
    final registerCubit = context.watch<RegisterFormCubit>();

    return Form(
      key: _formKey,
      child: Column(
        children: [
          CustomTextFormField(
            label: 'Username',
            hint: 'Enter your username',
            icon: const Icon(Icons.person_outline),
            onChanged: (value) {
              registerCubit.usernameChanged(value);
              _formKey.currentState?.validate();
            },
            validator: (value) {
              if (value == null || value.isEmpty || value.trim().isEmpty) return 'Field is required';
              if (value.length < 6) return 'Username must be at least 6 characters';
              return null;
            },
          ),

          const SizedBox(height: 20),

          CustomTextFormField(
            label: 'Email',
            hint: 'Enter your email',
            icon: const Icon(Icons.email),
            onChanged: (value) {
              registerCubit.emailChanged(value);
              _formKey.currentState?.validate();
            },
            validator: (value) {
              if (value == null || value.isEmpty || value.trim().isEmpty) return 'Field is required';
              if (!EmailValidator.validate(value)) return 'Invalid email format';
              return null;
            },
          ),

          const SizedBox(height: 20),

          CustomTextFormField(
            label: 'Password',
            hint: 'Enter your password',
            icon: const Icon(Icons.lock_outline),
            obscureText: true,
            onChanged: (value) {
              registerCubit.passwordChanged(value);
              _formKey.currentState?.validate();
            },
            validator: (value) {
              if (value == null || value.isEmpty || value.trim().isEmpty) return 'Field is required';
              if (value.length < 6) return 'Password must be at least 6 characters';
              return null;
            },
          ),

          const SizedBox(height: 20),

          FilledButton.tonalIcon(
            icon: const Icon(Icons.person_add),
            label: const Text('Register'),
            onPressed: () {
              if (!_formKey.currentState!.validate()) return;

              registerCubit.onSubmit();
            },
          ),
        ],
      ),
    );
  }
}
