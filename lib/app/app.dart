import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'theme/app_theme.dart';
import '../features/home/view/home_page.dart';
import '../features/theme/bloc/theme_cubit.dart';
import '../features/theme/model/theme_option.dart';

class ThemeTutorialApp extends StatelessWidget {
  const ThemeTutorialApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ThemeCubit(),
      child: BlocBuilder<ThemeCubit, ThemeOption>(
        builder: (context, themeOption) {
          return MaterialApp(
            title: 'Theme Mode Tutorial',
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: themeOption.themeMode,
            home: const HomePage(),
          );
        },
      ),
    );
  }
}
