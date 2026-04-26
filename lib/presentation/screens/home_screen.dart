import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:forms_app/presentation/providers/blocs/theme_cubit/theme_cubit.dart';

class HomeScreen extends StatelessWidget {
  static const String name = 'home-screen';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = context.watch<ThemeCubit>().state.isDarkMode;

    return Scaffold(
      appBar: AppBar(
        actions: [IconButton(icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode), onPressed: () => context.read<ThemeCubit>().toggleTheme())],
      ),
      body: ListView(
        children: [
          ListTile(title: const Text('Cubits'), subtitle: const Text('Gestor de estado simple'), trailing: const Icon(Icons.arrow_forward_ios), onTap: () => context.push('/cubits')),

          ListTile(title: const Text('Bloc Counter'), subtitle: const Text('Gestor de estado avanzado'), trailing: const Icon(Icons.arrow_forward_ios), onTap: () => context.push('/counter-bloc')),

          Padding(padding: const EdgeInsets.symmetric(vertical: 10), child: Divider()),

          ListTile(title: const Text('Register'), subtitle: const Text('Formulario de registro'), trailing: const Icon(Icons.arrow_forward_ios), onTap: () => context.push('/register')),
        ],
      ),
    );
  }
}
