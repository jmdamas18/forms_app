import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatelessWidget {
  static const String name = 'home-screen';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
