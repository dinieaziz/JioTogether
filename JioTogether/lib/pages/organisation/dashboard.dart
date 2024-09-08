// TODO: Dashboard Page

import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/pages/organisation/activity/manage_activity.dart';
import 'package:jio_together/pages/organisation/rewards/manage_rewards.dart';
import 'package:jio_together/pages/organisation/scanner.dart';
import 'package:jio_together/pages/organisation/view_insights.dart';
import 'package:jio_together/utils/check_login.dart';
import 'package:jio_together/components/qr_scanner.dart';
import 'package:flutter/material.dart';
import 'dart:async';

import 'package:shared_preferences/shared_preferences.dart';

class ActionCard extends StatelessWidget {
  final Color color;
  final Color splashColor;
  final String text;
  final VoidCallback action;

  const ActionCard({
    super.key,
    required this.color,
    required this.splashColor,
    required this.text,
    required this.action,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        splashColor: splashColor,
        onTap: action,
        child: Container(
          height: (MediaQuery.of(context).size.height - 434) / 2,
          width: (MediaQuery.of(context).size.width - 72) / 2,
          child: Align(
            alignment: Alignment.bottomLeft,
            child: Padding(
                padding: const EdgeInsets.only(
                    left: 16.0, bottom: 16.0, right: 10.0),
                child: Text(text)),
          ),
        ),
      ),
    );
  }
}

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
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(120),
        child: TopNav(action: "Logout"),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF6F5F8), Color(0xFFD6E7EB)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 0.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              "Hi Jane",
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(color: Theme.of(context).colorScheme.onPrimary),
            ),
            Text(
              "From LionBefrienders",
              style: Theme.of(context).textTheme.labelLarge,
            ),
            Text(
              "What would you like to do today?",
              style: Theme.of(context)
                  .textTheme
                  .bodyLarge
                  ?.copyWith(color: Theme.of(context).colorScheme.onPrimary),
            ),
            const SizedBox(height: 32),
            Wrap(
              spacing: 16,
              runSpacing: 16,
              children: [
                ActionCard(
                  color: Color(0xFF6EB6FE),
                  splashColor: Color(0xFF6CB2FF),
                  text: "Register Participant",
                  action: () => {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ScannerPage(),
                      ),
                    )
                  },
                ),
                ActionCard(
                  color: Color(0xFFFF7A78),
                  splashColor: Color(0xFFFF6173),
                  text: "Manage Activities",
                  action: () => {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ManageActivityPage(),
                      ),
                    )
                  },
                ),
                ActionCard(
                  color: Color(0xFF767DF2),
                  splashColor: Color(0xFF7B83FF),
                  text: "Manage Rewards",
                  action: () => {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ManageRewardsPage(),
                      ),
                    )
                  },
                ),
                ActionCard(
                  color: Color(0xFFFFAD5A),
                  splashColor: Color(0xFFEBA15D),
                  text: "View Insights",
                  action: () => {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ViewInsightsPage(),
                      ),
                    )
                  },
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
