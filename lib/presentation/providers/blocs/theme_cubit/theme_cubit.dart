import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:forms_app/config/theme/app_theme.dart';

class ThemeCubit extends Cubit<AppTheme> {
  ThemeCubit() : super(const AppTheme());

  // Alterna entre tema oscuro y claro
  void toggleTheme() {
    emit(AppTheme(isDarkMode: !state.isDarkMode));
  }
}
