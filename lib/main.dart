import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:permission_handler/permission_handler.dart';
import 'core/theme.dart';
import 'screens/splash_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const ProviderScope(child: WolfeCutApp()));
}

class WolfeCutApp extends StatefulWidget {
  const WolfeCutApp({super.key});
  @override
  State<WolfeCutApp> createState() => _WolfeCutAppState();
}

class _WolfeCutAppState extends State<WolfeCutApp> {
  @override
  void initState() {
    super.initState();
    _requestPermissions();
  }

  Future<void> _requestPermissions() async {
    try {
      await [Permission.videos, Permission.audio, Permission.storage].request();
    } catch (e) {
      debugPrint('Permission failed: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WolfeCut AI',
      debugShowCheckedModeBanner: false,
      theme: WolfeTheme.darkTheme,
      darkTheme: WolfeTheme.darkTheme,
      themeMode: ThemeMode.dark,
      home: const SplashScreen(),
    );
  }
}