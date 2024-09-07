// TODO: Dashboard Page

import 'package:age_together/pages/login.dart';
import 'package:age_together/pages/organisation/scanner.dart';
import 'package:age_together/utils/check_login.dart';
import 'package:age_together/components/qr_scanner.dart';
import 'package:flutter/material.dart';
import 'dart:async';

import 'package:shared_preferences/shared_preferences.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() {
    return _DashboardPageState();
  }
}

class _DashboardPageState extends State<DashboardPage> {
  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    String? userId = await isLoggedIn();

    if (userId == null) {
      // Navigate to the LoginPage and clear the navigation stack
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
        (Route<dynamic> route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Column(
        children: [
          const SizedBox(height: 60.0),
          Row(
            children: [
              const SizedBox(width: 20.0),
              Text("Dashboard"),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.qr_code_scanner),
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) => ScannerPage(),
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.logout),
                onPressed: () async {
                  // Clear the shared_preferences
                  final SharedPreferences prefs =
                      await SharedPreferences.getInstance();
                  await prefs.remove("userid");

                  // Clear the user's data and navigate to the LoginPage
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const LoginPage()),
                    (Route<dynamic> route) => false,
                  );
                },
              ),
            ],
          )
        ],
      ),
    );
  }
}
