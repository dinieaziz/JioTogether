import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:jio_together/pages/common/splash_screen.dart';
import 'package:flutter/material.dart';

import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:jio_together/utils/translate_preference.dart';

void main() async {
  final String defaultLocale = Platform.localeName;
  print(defaultLocale);

  var delegate = await LocalizationDelegate.create(
      fallbackLocale: 'en_SG',
      preferences: TranslatePreferences(),
      supportedLocales: ['en_SG', 'zh_SG', 'ms_SG', 'ta_SG']);

  runApp(LocalizedApp(delegate, const MainApp()));
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  final colorScheme = const ColorScheme(
    primary: Color(0xFF0C1619),
    onPrimary: Color(0xFF0C1619),
    secondary: Color(0xFFEBEBEB),
    onSecondary: Color(0xFF0C1619),
    tertiary: Color(0xFFFF3F25),
    primaryContainer: Color(0xFFBFECC6),
    secondaryContainer: Color(0xFFF7FFD6),
    tertiaryContainer: Color(0xFFEDFAFF),
    surface: Color(0xFFD6E7EB),
    onSurface: Color(0xFF0C1619),
    error: Colors.red,
    onError: Colors.red,
    brightness: Brightness.light,
  );

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    var localizationDelegate = LocalizedApp.of(context).delegate;

    return LocalizationProvider(
      state: LocalizationProvider.of(context).state,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        localizationsDelegates: [
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
          localizationDelegate
        ],
        supportedLocales: localizationDelegate.supportedLocales,
        locale: localizationDelegate.currentLocale,
        theme: ThemeData(
          colorScheme: colorScheme,
          textTheme: TextTheme(
            displayLarge: GoogleFonts.righteous(
                fontSize: 36,
                fontWeight: FontWeight.w500,
                color: const Color(0xFFFF3F25)),
            displayMedium: GoogleFonts.righteous(
                fontSize: 24,
                fontWeight: FontWeight.w500,
                color: const Color(0xFFFF3F25)),
            bodyLarge: GoogleFonts.montserrat(
                fontSize: 24,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF202020)),
            bodyMedium: GoogleFonts.montserrat(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: const Color(0xFFFFFFFF)),
            bodySmall: GoogleFonts.montserrat(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF202020)),
            titleLarge: GoogleFonts.montserrat(
                fontSize: 36,
                fontWeight: FontWeight.w500,
                color: const Color(0xFFFF3F25)),
            titleMedium: GoogleFonts.montserrat(
                fontSize: 24,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF697A21)),
            titleSmall: GoogleFonts.montserrat(
                fontSize: 20,
                fontWeight: FontWeight.w500,
                color: const Color(0xFFFF3F25)),
            labelLarge: GoogleFonts.montserrat(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: const Color(0xFFFF3F25)),
            labelMedium: GoogleFonts.montserrat(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF747474)),
            labelSmall: GoogleFonts.montserrat(
                fontSize: 8, fontWeight: FontWeight.w500, color: Colors.white),
          ),
        ),
        home: const OnboardingPage(),
      ),
    );
  }
}
