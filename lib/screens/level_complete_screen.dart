import 'package:flutter/material.dart';
import '../core/theme.dart';
import 'login_screen.dart'; // To use grid painter

class LevelCompleteScreen extends StatelessWidget {
  const LevelCompleteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: GridPainter())),
          Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Container(
                decoration: AppTheme.hudPanelDecoration,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const HudHeader(title: 'System Upgrade Protocol'),
                    Padding(
                      padding: const EdgeInsets.all(32.0),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: Colors.greenAccent,
                                width: 2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.greenAccent.withValues(alpha: 0.2),
                                  blurRadius: 20,
                                  spreadRadius: 5,
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.check_circle_outline,
                              color: Colors.greenAccent,
                              size: 100,
                            ),
                          ),
                          const SizedBox(height: 32),
                          Text(
                            'SYSTEM VALIDATION PASSED',
                            style: Theme.of(context).textTheme.headlineMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.greenAccent,
                                  letterSpacing: 2.0,
                                ),
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 16),
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                            color: Colors.greenAccent.withValues(alpha: 0.1),
                            child: const Text(
                              'Phase Diagnostics Successful. Access Granted.',
                              style: TextStyle(
                                fontSize: 16,
                                color: AppTheme.textBright,
                                fontStyle: FontStyle.italic,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          const SizedBox(height: 32),
                          ElevatedButton.icon(
                            onPressed: () {
                              Navigator.pop(context); // Go back to dashboard
                            },
                            icon: const Icon(Icons.arrow_back),
                            label: const Text('RETURN TO CONTROL PANEL'),
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 32,
                                vertical: 20,
                              ),
                              backgroundColor: AppTheme.panelBorder,
                              side: const BorderSide(
                                color: Colors.greenAccent,
                                width: 2,
                              ),
                              foregroundColor: Colors.greenAccent,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
