import 'dart:io' show Platform;

import 'package:material_ui/material_ui.dart';

import 'core/theme/app_theme.dart';
import 'screens/home/home_shell.dart';
import 'screens/home/ios_home_shell.dart';

class MinaGramApp extends StatelessWidget {
  const MinaGramApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MinaGram',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: Platform.isIOS ? const IosHomeShell() : const HomeShell(),
    );
  }
}
