import 'package:flutter/material.dart';
import 'package:app_ru_reverso/core/theme/app_theme.dart';
import 'package:app_ru_reverso/features/shell/presentation/pages/main_shell_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const UtfprApp());
}

class UtfprApp extends StatelessWidget {
  const UtfprApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UTFPR Mobile',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
      home: const MainShellPage(),
    );
  }
}
