import 'package:flutter_bloc/flutter_bloc.dart';

import '../model/theme_option.dart';

class ThemeCubit extends Cubit<ThemeOption> {
  ThemeCubit() : super(ThemeOption.system);

  void changeTheme(ThemeOption themeOption) {
    emit(themeOption);
  }
}
