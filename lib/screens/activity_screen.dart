import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/game_provider.dart';
import '../core/theme.dart';
import 'level_complete_screen.dart';
import 'login_screen.dart'; // To use grid painter

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

  void _completeActivity(
    BuildContext context,
    int points,
    String activityName,
  ) async {
    final game = context.read<GameProvider>();
    bool leveledUp = await game.addStabilityPoints(points);

    if (context.mounted) {
      if (leveledUp) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LevelCompleteScreen()),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: AppTheme.neonBlue.withValues(alpha: 0.9),
            content: Text(
              '+$points Stability from $activityName',
              style: const TextStyle(
                color: AppTheme.darkBg,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'DEBUG LOG & TASKS',
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(letterSpacing: 2.0),
        ),
        backgroundColor: AppTheme.panelBg.withValues(alpha: 0.9),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(2),
          child: Container(color: AppTheme.neonRed, height: 2),
        ),
      ),
      body: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: GridPainter())),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const HudHeader(title: 'Active Anomalies Detected'),
                const SizedBox(height: 16),

                Expanded(
                  child: ListView(
                    children: [
                      _buildActivityCard(
                        context,
                        'Fragmentation Error',
                        'Defragment Memory (Walking)',
                        'Take a 5-minute walk to clear system cache and restore contiguous memory blocks.',
                        Icons.directions_walk,
                        20,
                        'assets/scifi_walk.png', // Or another generic asset if available
                      ),
                      _buildActivityCard(
                        context,
                        'Kinetic Misalignment',
                        'Recalibrate Sensors (Stretching)',
                        'Perform 3 minutes of upper body stretches to realign hardware gyroscopes.',
                        Icons.accessibility_new,
                        15,
                        'assets/scifi_stretch.png',
                      ),
                      _buildActivityCard(
                        context,
                        'Power Output Deficiency',
                        'Stress Test (Squats)',
                        'Perform 15 squats to ensure hardware durability and boost energy levels under load.',
                        Icons.fitness_center,
                        30,
                        'assets/scifi_squat.png',
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActivityCard(
    BuildContext context,
    String errorType,
    String title,
    String description,
    IconData icon,
    int points,
    String defaultAsset,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      decoration: AppTheme.hudPanelDecoration,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppTheme.neonRed.withValues(alpha: 0.1),
              border: const Border(
                bottom: BorderSide(color: AppTheme.neonRed, width: 1),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.warning_amber_rounded,
                  color: AppTheme.neonRed,
                  size: 16,
                ),
                const SizedBox(width: 8),
                Text(
                  errorType.toUpperCase(),
                  style: const TextStyle(
                    color: AppTheme.neonRed,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Activity Image representation
                Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: AppTheme.panelBg,
                    border: Border.all(
                      color: AppTheme.neonBlue.withValues(alpha: 0.5),
                    ),
                  ),
                  child: Image.asset(
                    defaultAsset,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) =>
                        Icon(icon, size: 40, color: AppTheme.neonBlue),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          color: AppTheme.textBright,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        description,
                        style: TextStyle(
                          color: AppTheme.textBright.withValues(alpha: 0.7),
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(color: AppTheme.neonBlue),
                              borderRadius: BorderRadius.circular(2),
                            ),
                            child: Text(
                              'REWARD: +$points',
                              style: const TextStyle(
                                color: AppTheme.neonBlue,
                                fontSize: 10,
                              ),
                            ),
                          ),
                          ElevatedButton(
                            onPressed: () =>
                                _completeActivity(context, points, title),
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),
                              backgroundColor: AppTheme.neonBlue,
                              foregroundColor: AppTheme.darkBg,
                            ),
                            child: const Text('EXECUTE'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
