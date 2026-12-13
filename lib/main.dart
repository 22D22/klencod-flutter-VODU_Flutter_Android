import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/app_shell.dart';
import 'theme.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);
  runApp(const VoduApp());
}

class VoduApp extends StatelessWidget {
  const VoduApp({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'VODU',
    debugShowCheckedModeBanner: false,
    theme: VoduTheme.dark,
    home: const AppShell(),
  );
}