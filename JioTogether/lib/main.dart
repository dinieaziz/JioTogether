import 'package:jio_together/pages/splash_screen.dart';
import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  final colorScheme = const ColorScheme(
    primary: Color(0xFFC5D8D1),
    onPrimary: Color(0xFF697A21),
    secondary: Color(0xFFF1F1F1),
    onSecondary: Color(0xFFFCFCFC),
    tertiary: Color(0xFF67B274),
    primaryContainer: Color(0xFFBFECC6),
    secondaryContainer: Color(0xFFF7FFD6),
    tertiaryContainer: Color(0xFFEDFAFF),
    surface: Color(0xFFC5D8D1),
    onSurface: Color(0xFF697A21),
    error: Colors.red,
    onError: Colors.red,
    brightness: Brightness.light,
  );

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: colorScheme,
        textTheme: TextTheme(
          displayLarge: GoogleFonts.montserrat(
              fontSize: MediaQuery.of(context).size.width > 385 ? 40 : 36,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF697A21)),
          bodyLarge: GoogleFonts.montserrat(
              fontSize: 24,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF202020)),
          bodyMedium: GoogleFonts.montserrat(
              fontSize: 20,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF202020)),
          bodySmall: GoogleFonts.montserrat(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF202020)),
          titleLarge: GoogleFonts.montserrat(
              fontSize: 36,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF697A21)),
          titleMedium: GoogleFonts.montserrat(
              fontSize: 24,
              fontWeight: FontWeight.w600,
              color: const Color(0xFF697A21)),
          titleSmall: GoogleFonts.montserrat(
              fontSize: 20,
              fontWeight: FontWeight.w400,
              color: const Color(0xFFEEEEEE)),
          labelLarge: GoogleFonts.montserrat(
              fontSize: 14,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF202020)),
          labelMedium: GoogleFonts.montserrat(
              fontSize: 12,
              fontWeight: FontWeight.w400,
              color: const Color(0xFF747474)),
          labelSmall: GoogleFonts.montserrat(
              fontSize: 8, fontWeight: FontWeight.w400, color: Colors.white),
        ),
      ),
      home: const OnboardingPage(),
    );
  }
}
