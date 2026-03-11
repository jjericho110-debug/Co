import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../core/theme.dart';
import 'dashboard_screen.dart';
import 'login_screen.dart'; // To use grid painter

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  void _register() async {
    final auth = context.read<AuthProvider>();
    final success = await auth.register(
      _usernameController.text.trim(),
      _passwordController.text,
    );

    if (success && mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const DashboardScreen()),
        (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(child: CustomPaint(painter: GridPainter())),
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Container(
                width: 400,
                decoration: AppTheme.hudPanelDecoration,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const HudHeader(title: 'System Registration'),
                    Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        children: [
                          Container(
                            decoration: AppTheme.hudNeonPanelDecoration,
                            padding: const EdgeInsets.all(8),
                            child: Image.asset(
                              'assets/benz.png',
                              height: 120,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  const Icon(
                                    Icons.settings_system_daydream,
                                    size: 80,
                                    color: AppTheme.neonBlue,
                                  ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Format & Install New OS...',
                            style: TextStyle(
                              color: AppTheme.neonBlue,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                          const SizedBox(height: 24),
                          TextField(
                            controller: _usernameController,
                            style: const TextStyle(color: AppTheme.neonBlue),
                            decoration: const InputDecoration(
                              labelText: 'New System ID',
                            ),
                          ),
                          const SizedBox(height: 16),
                          TextField(
                            controller: _passwordController,
                            style: const TextStyle(color: AppTheme.neonBlue),
                            decoration: const InputDecoration(
                              labelText: 'Set Access Code',
                            ),
                            obscureText: true,
                          ),
                          const SizedBox(height: 24),
                          if (auth.errorMessage != null)
                            Container(
                              padding: const EdgeInsets.all(8),
                              color: AppTheme.neonRed.withValues(alpha: 0.2),
                              child: Text(
                                auth.errorMessage!,
                                style: const TextStyle(color: AppTheme.neonRed),
                              ),
                            ),
                          if (auth.errorMessage != null)
                            const SizedBox(height: 24),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: auth.isLoading ? null : _register,
                              child: auth.isLoading
                                  ? const SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(
                                        color: AppTheme.neonBlue,
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : const Text('REGISTER SYSTEM'),
                            ),
                          ),
                          const SizedBox(height: 16),
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: const Text(
                              'Return to Login',
                              style: TextStyle(
                                color: AppTheme.textBright,
                                decoration: TextDecoration.underline,
                              ),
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
