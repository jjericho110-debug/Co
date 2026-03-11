import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme.dart';
import '../providers/auth_provider.dart';
import '../providers/game_provider.dart';
import 'login_screen.dart'; // For GridPainter

class MedicalDiagnosisScreen extends StatefulWidget {
  final int score;
  final int totalQuestions;

  const MedicalDiagnosisScreen({
    super.key,
    required this.score,
    required this.totalQuestions,
  });

  @override
  State<MedicalDiagnosisScreen> createState() => _MedicalDiagnosisScreenState();
}

class _MedicalDiagnosisScreenState extends State<MedicalDiagnosisScreen> {
  bool _isProcessing = true;

  @override
  void initState() {
    super.initState();
    _processResults();
  }

  Future<void> _processResults() async {
    // Simulate processing time
    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      final gameProvider = context.read<GameProvider>();
      final xpGained = widget.score * 25;

      if (xpGained > 0) {
        await gameProvider.addStabilityPoints(xpGained);
      }

      setState(() {
        _isProcessing = false;
      });
    }
  }

  String _getTrophy() {
    if (widget.score == widget.totalQuestions) return 'Gold Trophy 🏆';
    if (widget.score >= widget.totalQuestions - 2) return 'Silver Trophy 🥈';
    return 'Bronze Trophy 🥉';
  }

  String _getSubtitle() {
    if (widget.score == widget.totalQuestions) {
      return 'System fully restored! Treatment successful.';
    }
    return 'Treatment partially successful. Keep practicing to reach gold.';
  }

  Color _getTrophyColor() {
    if (widget.score == widget.totalQuestions) return Colors.amber;
    if (widget.score >= widget.totalQuestions - 2) return Colors.grey.shade400;
    return Colors.brown.shade400;
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final user = auth.currentUser;
    final xpGained = widget.score * 25;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Diagnosis Report',
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(letterSpacing: 1.5),
        ),
        backgroundColor: AppTheme.panelBg.withValues(alpha: 0.9),
      ),
      body: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: GridPainter())),
          Center(
            child: _isProcessing
                ? Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const CircularProgressIndicator(color: AppTheme.neonBlue),
                      const SizedBox(height: 24),
                      Text(
                        'Analyzing System Integrity...',
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: AppTheme.neonBlue,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  )
                : SingleChildScrollView(
                    padding: const EdgeInsets.all(24.0),
                    child: Container(
                      width: 400,
                      decoration: AppTheme.hudPanelDecoration,
                      padding: const EdgeInsets.all(32.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            'TREATMENT COMPLETE',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: AppTheme.neonBlue,
                              letterSpacing: 2,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _getSubtitle(),
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 14,
                              color: AppTheme.textBright,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                          const SizedBox(height: 32),
                          // User Info
                          if (user != null) ...[
                            Text(
                              'ID: ${user.username}',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: AppTheme.neonBlue,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Current Level: ${user.level}',
                              style: const TextStyle(
                                fontSize: 16,
                                color: AppTheme.textBright,
                              ),
                            ),
                            const SizedBox(height: 24),
                          ],
                          // Score & XP
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: AppTheme.panelBg,
                              border: Border.all(
                                color: AppTheme.neonBlue.withValues(alpha: 0.3),
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Column(
                              children: [
                                Text(
                                  'Functions Fixed: ${widget.score} / ${widget.totalQuestions}',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    color: AppTheme.textBright,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  '+$xpGained XP',
                                  style: const TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.greenAccent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),
                          // Trophy
                          Icon(
                            Icons.emoji_events,
                            size: 80,
                            color: _getTrophyColor(),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _getTrophy(),
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: _getTrophyColor(),
                            ),
                          ),
                          const SizedBox(height: 48),
                          // Action Button
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(
                                  vertical: 18,
                                ),
                                backgroundColor: AppTheme.panelBg,
                                side: const BorderSide(
                                  color: AppTheme.neonBlue,
                                ),
                              ),
                              onPressed: () {
                                Navigator.pop(
                                  context,
                                ); // Go back to medical dashboard or dashboard
                              },
                              child: const Text(
                                'BACK TO DASHBOARD',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: AppTheme.neonBlue,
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
