import 'package:flutter/material.dart';
import '../core/theme.dart';
import 'medical_quiz_screen.dart';
import 'login_screen.dart'; // Needed for GridPainter

class MedicalDashboardScreen extends StatelessWidget {
  const MedicalDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'humanOS medical dashboard',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            letterSpacing: 1.5,
            color: AppTheme.neonRed,
          ),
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
          Center(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Container(
                decoration: AppTheme.hudPanelDecoration.copyWith(
                  border: Border.all(
                    color: AppTheme.neonRed.withValues(alpha: 0.5),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: AppTheme.neonRed.withValues(alpha: 0.1),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.warning_amber_rounded,
                      size: 80,
                      color: AppTheme.neonRed,
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'WE GOTTA FIX THE FUNCTION',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: AppTheme.neonRed,
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'The functions are not responding.\nSystem is paralyzed.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: AppTheme.textBright,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    const SizedBox(height: 48),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          backgroundColor: AppTheme.neonRed.withValues(
                            alpha: 0.2,
                          ),
                          side: const BorderSide(
                            color: AppTheme.neonRed,
                            width: 2,
                          ),
                        ),
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const MedicalQuizScreen(),
                            ),
                          );
                        },
                        child: const Text(
                          'BEGIN TREATMENT',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: AppTheme.neonRed,
                          ),
                        ),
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
