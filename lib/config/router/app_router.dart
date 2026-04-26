import 'package:go_router/go_router.dart';

import 'package:forms_app/presentation/screens/screens.dart';

final appRouter = GoRouter(
  routes: [
    GoRoute(path: '/', name: HomeScreen.name, builder: (context, state) => const HomeScreen()),
    GoRoute(path: '/cubits', name: CubitCounterScreen.name, builder: (context, state) => const CubitCounterScreen()),
    GoRoute(path: '/counter-bloc', name: BlocCounterScreen.name, builder: (context, state) => const BlocCounterScreen()),
    GoRoute(path: '/register', name: RegisterScreen.name, builder: (context, state) => const RegisterScreen()),
  ],
);
