import 'package:flutter/material.dart';
import '../core/theme.dart';
import 'home_screen.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});
  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  static const List<Widget> _pages = [
    HomeScreen(),
    _Placeholder(title: 'Projects', icon: Icons.folder_outlined, text: 'Your edited projects will appear here.'),
    _Placeholder(title: 'AI Tools', icon: Icons.auto_awesome, text: 'Auto captions, silence cut, face tracking and more.'),
    _Placeholder(title: 'Templates', icon: Icons.grid_view_outlined, text: 'TikTok, Reels, Shorts and podcast templates.'),
    _Placeholder(title: 'Settings', icon: Icons.settings_outlined, text: 'Quality, storage, language and app settings.'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (value) => setState(() => _index = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home, color: WolfeTheme.neonBlue), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.folder_outlined), selectedIcon: Icon(Icons.folder, color: WolfeTheme.neonBlue), label: 'Projects'),
          NavigationDestination(icon: Icon(Icons.auto_awesome_outlined), selectedIcon: Icon(Icons.auto_awesome, color: WolfeTheme.neonBlue), label: 'AI Tools'),
          NavigationDestination(icon: Icon(Icons.grid_view_outlined), selectedIcon: Icon(Icons.grid_view, color: WolfeTheme.neonBlue), label: 'Templates'),
          NavigationDestination(icon: Icon(Icons.settings_outlined), selectedIcon: Icon(Icons.settings, color: WolfeTheme.neonBlue), label: 'Settings'),
        ],
      ),
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder({required this.title, required this.icon, required this.text});
  final String title;
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
            const SizedBox(height: 40),
            Center(
              child: Column(
                children: [
                  Icon(icon, size: 70, color: WolfeTheme.neonBlue),
                  const SizedBox(height: 16),
                  Text(text, textAlign: TextAlign.center, style: const TextStyle(color: WolfeTheme.textSecondary)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}