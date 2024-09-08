import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/pages/organisation/activity/manage_activity.dart';
import 'package:jio_together/pages/organisation/rewards/manage_rewards.dart';
import 'package:jio_together/pages/organisation/scanner.dart';
import 'package:jio_together/pages/organisation/view_insights.dart';
import 'package:jio_together/utils/check_login.dart';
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

  _registerParticipant() async {
    // TODO: When organisation clicks this, should check that there is an ongoing activity
    final String activityName = "Crochet";
    final String activityStartDate = "01-01-2024";
    final String activityEndDate = "05-01-2024";
    final String activityId = "66dd2c1f219c9418d873a147";

    // get orgnaization ID from shared preferences
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final organisationId = prefs.get('userid').toString();

    // Open dialog if there is an ongoing activity
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("Register Participant",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onPrimary)),
          content: RichText(
            text: TextSpan(
              style: DefaultTextStyle.of(context).style,
              children: <TextSpan>[
                TextSpan(
                    text: "Confirm registering for activity: ",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onPrimary)),
                TextSpan(
                    text: activityName,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.tertiary)),
                TextSpan(
                    text: ' from ',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onPrimary)),
                TextSpan(
                    text: activityStartDate,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.tertiary)),
                TextSpan(
                    text: ' to ',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.tertiary)),
                TextSpan(
                    text: activityEndDate,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.tertiary)),
              ],
            ),
          ),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancel',
                  style: TextStyle(fontWeight: FontWeight.w500)),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ScannerPage(
                      organisationId: organisationId,
                      activityId: activityId,
                      action: "register",
                    ),
                  ),
                );
              },
              child: const Text('Continue',
                  style: TextStyle(fontWeight: FontWeight.w500)),
            ),
          ],
        );
      },
    );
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
                  color: const Color(0xFF6EB6FE),
                  splashColor: const Color(0xFF6CB2FF),
                  text: "Register Participant",
                  action: _registerParticipant,
                ),
                ActionCard(
                  color: const Color(0xFFFF7A78),
                  splashColor: const Color(0xFFFF6173),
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
                  color: const Color(0xFF767DF2),
                  splashColor: const Color(0xFF7B83FF),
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
                  color: const Color(0xFFFFAD5A),
                  splashColor: const Color(0xFFEBA15D),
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
