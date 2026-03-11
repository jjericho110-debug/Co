import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color neonBlue = Color(0xFF00E5FF);
  static const Color neonRed = Color(0xFFFF1744);
  static const Color darkBg = Color(0xFF0A0F1A);
  static const Color panelBg = Color(0xFF111D2B);
  static const Color panelBorder = Color(0xFF1E3A5F);
  static const Color textBright = Color(0xFFE0F7FA);

  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: darkBg,
      primaryColor: neonBlue,
      colorScheme: const ColorScheme.dark(
        primary: neonBlue,
        secondary: neonRed,
        surface: panelBg,
      ),
      textTheme: GoogleFonts.rajdhaniTextTheme(ThemeData.dark().textTheme)
          .copyWith(
            displayLarge: GoogleFonts.orbitron(
              color: neonBlue,
              fontWeight: FontWeight.bold,
            ),
            titleLarge: GoogleFonts.orbitron(
              color: textBright,
              fontWeight: FontWeight.w600,
            ),
            bodyLarge: GoogleFonts.rajdhani(color: textBright, fontSize: 18),
            bodyMedium: GoogleFonts.rajdhani(color: textBright, fontSize: 16),
          ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: neonBlue.withValues(alpha: 0.1),
          foregroundColor: neonBlue,
          side: const BorderSide(color: neonBlue, width: 2),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          textStyle: GoogleFonts.orbitron(
            fontWeight: FontWeight.bold,
            letterSpacing: 1.5,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: panelBg,
        labelStyle: GoogleFonts.rajdhani(color: neonBlue.withValues(alpha: 0.7)),
        enabledBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: panelBorder, width: 1.5),
          borderRadius: BorderRadius.circular(4),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: const BorderSide(color: neonBlue, width: 2),
          borderRadius: BorderRadius.circular(4),
        ),
      ),
    );
  }

  static BoxDecoration hudPanelDecoration = BoxDecoration(
    color: panelBg.withValues(alpha: 0.8),
    border: Border.all(color: panelBorder, width: 1.5),
    borderRadius: BorderRadius.circular(8),
    boxShadow: [
      BoxShadow(
        color: neonBlue.withValues(alpha: 0.05),
        blurRadius: 10,
        spreadRadius: 1,
      ),
    ],
  );

  static BoxDecoration hudNeonPanelDecoration = BoxDecoration(
    color: panelBg.withValues(alpha: 0.9),
    border: Border.all(color: neonBlue.withValues(alpha: 0.5), width: 1.5),
    borderRadius: BorderRadius.circular(4),
    boxShadow: [
      BoxShadow(
        color: neonBlue.withValues(alpha: 0.2),
        blurRadius: 8,
        spreadRadius: 0,
      ),
    ],
  );
}

class HudHeader extends StatelessWidget {
  final String title;
  const HudHeader({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        color: AppTheme.panelBorder.withValues(alpha: 0.5),
        border: const Border(
          bottom: BorderSide(color: AppTheme.neonBlue, width: 2),
          top: BorderSide(color: AppTheme.panelBorder, width: 1),
        ),
      ),
      child: Text(
        title.toUpperCase(),
        style: GoogleFonts.orbitron(
          color: AppTheme.textBright,
          fontSize: 16,
          fontWeight: FontWeight.bold,
          letterSpacing: 2.0,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}
