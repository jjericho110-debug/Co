import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../providers/game_provider.dart';
import '../core/theme.dart';
import 'activity_screen.dart';
import 'login_screen.dart'; // To use grid painter
import 'medical_dashboard_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final game = context.watch<GameProvider>();
    final user = auth.currentUser;

    if (user == null) {
      return const SizedBox.shrink();
    }

    final levelName = game.getLevelName(user.level);
    final pointsRequired = game.getPointsRequiredForNextLevel(user.level);
    final progress = user.stabilityPoints / pointsRequired;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'HumanOS // Control Panel',
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(letterSpacing: 1.5),
        ),
        backgroundColor: AppTheme.panelBg.withValues(alpha: 0.9),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(2),
          child: Container(color: AppTheme.neonBlue, height: 2),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.power_settings_new, color: AppTheme.neonRed),
            onPressed: () {
              auth.logout();
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
              );
            },
          ),
        ],
      ),
      body: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: GridPainter())),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header Stats Box
                Container(
                  decoration: AppTheme.hudPanelDecoration,
                  child: Column(
                    children: [
                      const HudHeader(title: 'System Analysis'),
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'ID: ${user.username}',
                                  style: const TextStyle(
                                    color: AppTheme.neonBlue,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'STATE: $levelName',
                                  style: const TextStyle(
                                    color: AppTheme.textBright,
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: AppTheme.panelBorder,
                                border: Border.all(color: AppTheme.neonBlue),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Text(
                                'LVL ${user.level}',
                                style: const TextStyle(
                                  color: AppTheme.neonBlue,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 18,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Avatar scan area (Mock HUD)
                Expanded(
                  child: Container(
                    decoration: AppTheme.hudPanelDecoration,
                    child: Column(
                      children: [
                        const HudHeader(title: 'Level Assessment'),
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16.0,
                            vertical: 8.0,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _buildHudVital(
                                'Integrity',
                                '${(progress * 100).toInt()}%',
                                AppTheme.neonBlue,
                              ),
                              _buildHudVital(
                                'Stability',
                                '${user.stabilityPoints} pts',
                                AppTheme.neonBlue,
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              boxShadow: [
                                BoxShadow(
                                  color: AppTheme.neonBlue.withValues(
                                    alpha: 0.1,
                                  ),
                                  blurRadius: 20,
                                  spreadRadius: 5,
                                ),
                              ],
                            ),
                            child: Image.asset(
                              'assets/benz.png',
                              fit: BoxFit.contain,
                              errorBuilder: (context, error, stackTrace) =>
                                  const Icon(
                                    Icons.person_outline,
                                    size: 100,
                                    color: AppTheme.neonBlue,
                                  ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // System Monitor Progress Bar
                Container(
                  decoration: AppTheme.hudPanelDecoration,
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'SYSTEM MONITOR',
                            style: TextStyle(
                              color: AppTheme.neonBlue,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '${user.stabilityPoints} / $pointsRequired',
                            style: const TextStyle(color: AppTheme.textBright),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: progress,
                          minHeight: 12,
                          backgroundColor: AppTheme.panelBorder,
                          color: progress > 0.8
                              ? Colors.greenAccent
                              : AppTheme.neonBlue,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),

                // Action Button
                ElevatedButton.icon(
                  icon: const Icon(
                    Icons.warning_amber_rounded,
                    color: AppTheme.neonRed,
                  ),
                  label: const Text('ENGAGE DEBUG TASKS'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(20),
                    backgroundColor: AppTheme.panelBorder,
                    side: const BorderSide(color: AppTheme.neonRed, width: 2),
                    textStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const ActivityScreen()),
                    );
                  },
                ),
                const SizedBox(height: 16),

                // Medical Dashboard Button
                ElevatedButton.icon(
                  icon: const Icon(
                    Icons.medical_services_outlined,
                    color: AppTheme.neonRed,
                  ),
                  label: const Text('MEDICAL DASHBOARD'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(20),
                    backgroundColor: AppTheme.panelBorder,
                    side: const BorderSide(color: AppTheme.neonRed, width: 2),
                    textStyle: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const MedicalDashboardScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHudVital(String label, String value, Color color) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.panelBg.withValues(alpha: 0.8),
        border: Border.all(color: color.withValues(alpha: 0.5)),
        borderRadius: BorderRadius.circular(4),
      ),
      padding: const EdgeInsets.all(8),
      child: Column(
        children: [
          Text(
            label,
            style: TextStyle(color: color, fontSize: 10, letterSpacing: 1),
          ),
          Text(
            value,
            style: const TextStyle(
              color: AppTheme.textBright,
              fontWeight: FontWeight.bold,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
