import 'package:flutter/material.dart';

void main() {
  runApp(const RedemptorAchievementsApp());
}

class RedemptorAchievementsApp extends StatelessWidget {
  const RedemptorAchievementsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Achievements Demo',
      theme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.dark(
          primary: Colors.tealAccent.shade200,
          surface: const Color(0xFF111314),
        ),
        scaffoldBackgroundColor: const Color(0xFF0B0C0C),
        cardColor: const Color(0xFF121314),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Colors.white70),
          titleLarge: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      home: const AchievementsScreen(),
    );
  }
}

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: const BackButton(),
        title: const Text('Achievements'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView(
          children: [
            AchievementCard(
              title: 'Steps (Walking & Activity)',
              children: const [
                AchievementBadge(icon: Icons.diamond_outlined, label: '5,000 steps'),
                AchievementBadge(icon: Icons.star_border, label: '10,000 steps'),
                AchievementBadge(icon: Icons.star_border, label: '15,000 steps'),
                AchievementBadge(icon: Icons.star, label: '20,000 steps'),
                AchievementBadge(icon: Icons.stop_circle_outlined, label: '25,000 steps'),
                AchievementBadge(icon: Icons.emoji_events, label: '30,000+ steps'),
              ],
            ),
            const SizedBox(height: 16),
            AchievementCard(
              title: 'Weight (Weight Management)',
              children: const [
                AchievementBadge(icon: Icons.verified, label: 'Lost/Gained 1 kg'),
                AchievementBadge(icon: Icons.fitness_center, label: 'Lost/Gained 3 kg'),
                AchievementBadge(icon: Icons.fitness_center, label: 'Lost/Gained 5 kg'),
                AchievementBadge(icon: Icons.monitor_weight, label: 'Lost/Gained 10+ kg'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class AchievementCard extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const AchievementCard({super.key, required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            GridView.count(
              crossAxisCount: 3,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              childAspectRatio: 0.9,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              children: children,
            )
          ],
        ),
      ),
    );
  }
}

class AchievementBadge extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool locked;

  const AchievementBadge({super.key, required this.icon, required this.label, this.locked = true});

  @override
  Widget build(BuildContext context) {
    final Color badgeBg = const Color(0xFF1A1B1B);
    final Color iconColor = locked ? Colors.grey.shade400 : Theme.of(context).colorScheme.primary;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          decoration: BoxDecoration(
            color: badgeBg,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.4), blurRadius: 6, offset: const Offset(0, 3)),
            ],
          ),
          padding: const EdgeInsets.all(12),
          child: Stack(
            alignment: Alignment.center,
            children: [
              // decorative outer shape
              Positioned.fill(
                child: Align(
                  alignment: Alignment.topCenter,
                  child: Opacity(
                    opacity: 0.06,
                    child: Icon(Icons.celebration, size: 60, color: Colors.white),
                  ),
                ),
              ),
              CircleAvatar(
                radius: 28,
                backgroundColor: Colors.grey.shade900,
                child: Icon(icon, size: 28, color: iconColor),
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.white70, fontSize: 13),
        )
      ],
    );
  }
}
