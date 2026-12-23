import 'package:flutter/material.dart';
import 'screens/main_shell.dart';
import 'state/app_state.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const UMakeApp());
}

class UMakeApp extends StatefulWidget {
  const UMakeApp({super.key});

  @override
  State<UMakeApp> createState() => _UMakeAppState();
}

class _UMakeAppState extends State<UMakeApp> {
  late final UMakeAppState _appState;

  @override
  void initState() {
    super.initState();
    _appState = UMakeAppState();
  }

  @override
  void dispose() {
    _appState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _appState,
      builder: (context, _) {
        return MaterialApp(
          title: 'UMake - Beauty Community & Booking',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.lightTheme,
          home: MainShell(appState: _appState),
        );
      },
    );
  }
}
