import 'package:flutter/material.dart';
import '../core/theme.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _soon(BuildContext context, String name) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$name inakuja kwa update inayofuata')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tools = [
      (Icons.subtitles_outlined, 'Auto Captions'),
      (Icons.content_cut, 'Silence Cut'),
      (Icons.face_retouching_natural, 'Face Track'),
      (Icons.blur_on, 'Background'),
      (Icons.graphic_eq, 'Enhance Voice'),
      (Icons.translate, 'Translate'),
      (Icons.movie_outlined, 'B-Roll AI'),
      (Icons.analytics_outlined, 'Viral Score'),
    ];

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Row(
            children: [
              Icon(Icons.pets, color: WolfeTheme.neonBlue, size: 34),
              SizedBox(width: 10),
              Text('WolfeCut AI', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w900)),
              Spacer(),
              Icon(Icons.notifications_none),
            ],
          ),
          const SizedBox(height: 28),
          const Text('Create something\npowerful today.', style: TextStyle(fontSize: 32, height: 1.15, fontWeight: FontWeight.w900)),
          const SizedBox(height: 10),
          const Text('Offline AI video editing, made for creators.', style: TextStyle(color: WolfeTheme.textSecondary)),
          const SizedBox(height: 24),
          SizedBox(
            height: 58,
            child: ElevatedButton.icon(
              onPressed: () => _soon(context, 'Video picker'),
              icon: const Icon(Icons.add),
              label: const Text('New Project'),
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(child: OutlinedButton.icon(onPressed: () => _soon(context, 'Record'), icon: const Icon(Icons.videocam_outlined), label: const Text('Record'))),
              const SizedBox(width: 12),
              Expanded(child: OutlinedButton.icon(onPressed: () => _soon(context, 'Import audio'), icon: const Icon(Icons.audiotrack), label: const Text('Audio'))),
            ],
          ),
          const SizedBox(height: 32),
          const Text('AI Tools', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 14),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: tools.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 4,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.82,
            ),
            itemBuilder: (context, index) {
              final tool = tools[index];
              return InkWell(
                onTap: () => _soon(context, tool.$2),
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: WolfeTheme.surface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: WolfeTheme.border),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(tool.$1, color: WolfeTheme.neonBlue, size: 28),
                      const SizedBox(height: 8),
                      Text(tool.$2, textAlign: TextAlign.center, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600)),
                    ],
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 32),
          const Text('Recent Projects', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              color: WolfeTheme.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: WolfeTheme.border),
            ),
            child: const Column(
              children: [
                Icon(Icons.movie_creation_outlined, size: 52, color: WolfeTheme.textSecondary),
                SizedBox(height: 12),
                Text('No projects yet', style: TextStyle(fontWeight: FontWeight.bold)),
                SizedBox(height: 6),
                Text('Tap New Project to import your first video.', textAlign: TextAlign.center, style: TextStyle(color: WolfeTheme.textSecondary)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}