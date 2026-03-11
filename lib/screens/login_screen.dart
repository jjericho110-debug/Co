import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';
import '../core/theme.dart';
import 'dashboard_screen.dart';
import 'register_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _usernameController = TextEditingController();
  final _passwordController = TextEditingController();

  void _login() async {
    final auth = context.read<AuthProvider>();
    final success = await auth.login(
      _usernameController.text.trim(),
      _passwordController.text,
    );

    if (success && mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const DashboardScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      body: Stack(
        children: [
          // Background grid simulation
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
                    const HudHeader(title: 'HumanOS Debug'),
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
                                    Icons.computer,
                                    size: 80,
                                    color: AppTheme.neonBlue,
                                  ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'Initializing System...',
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
                              labelText: 'System ID',
                            ),
                          ),
                          const SizedBox(height: 16),
                          TextField(
                            controller: _passwordController,
                            style: const TextStyle(color: AppTheme.neonBlue),
                            decoration: const InputDecoration(
                              labelText: 'Access Code',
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
                              onPressed: auth.isLoading ? null : _login,
                              child: auth.isLoading
                                  ? const SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: CircularProgressIndicator(
                                        color: AppTheme.neonBlue,
                                        strokeWidth: 2,
                                      ),
                                    )
                                  : const Text('LOGIN'),
                            ),
                          ),
                          const SizedBox(height: 16),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const RegisterScreen(),
                                ),
                              );
                            },
                            child: const Text(
                              'Establish New Connection [REGISTER]',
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

class GridPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = AppTheme.panelBorder.withValues(alpha: 0.3)
      ..strokeWidth = 1;

    for (double i = 0; i < size.width; i += 40) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }
    for (double i = 0; i < size.height; i += 40) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
