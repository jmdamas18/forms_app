import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'config/theme/app_theme.dart';
import 'package:forms_app/config/router/app_router.dart';
import 'package:forms_app/presentation/providers/blocs/theme_cubit/theme_cubit.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ThemeCubit(),
      child: BlocBuilder<ThemeCubit, AppTheme>(
        builder: (context, appTheme) {
          return MaterialApp.router(routerConfig: appRouter, debugShowCheckedModeBanner: false, theme: appTheme.getTheme());
        },
      ),
    );
  }
}
