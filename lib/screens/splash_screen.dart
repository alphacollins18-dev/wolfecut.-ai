import 'dart:async';
import 'package:flutter/material.dart';
import '../core/theme.dart';
import 'main_shell.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const MainShell()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: WolfeTheme.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 125,
              height: 125,
              decoration: BoxDecoration(
                color: WolfeTheme.surface,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: WolfeTheme.neonBlue, width: 1.5),
              ),
              child: const Icon(Icons.pets, size: 75, color: WolfeTheme.neonBlue),
            ),
            const SizedBox(height: 28),
            const Text('WOLFE', style: TextStyle(fontSize: 34, fontWeight: FontWeight.w900, letterSpacing: 5, color: Colors.white)),
            const Text('CUT AI', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, letterSpacing: 9, color: WolfeTheme.neonBlue)),
            const SizedBox(height: 18),
            const Text('EDIT SMARTER. CREATE FASTER.', style: TextStyle(fontSize: 10, letterSpacing: 2, color: WolfeTheme.textSecondary)),
          ],
        ),
      ),
    );
  }
}