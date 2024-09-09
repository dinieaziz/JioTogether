import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/utils/check_login.dart';
import 'package:flutter/material.dart';
import 'dart:async';

class RedeemRewardPage extends StatefulWidget {
  final String? userId;

  const RedeemRewardPage({super.key, required this.userId});

  @override
  State<RedeemRewardPage> createState() {
    return _RedeemRewardPageState();
  }
}

class _RedeemRewardPageState extends State<RedeemRewardPage> {
  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
    _fetchUser();

    _fetchUserRewards();
  }

  Future<void> _fetchUser() async {
    // Fetch user details

    // Also fetch from userRewards
  }

  Future<void> _fetchUserRewards() async {
    // Fetch from userRewards

    // Use reward ids to fetch rewards

    // Mock data
  }

  Future<void> _checkLoginStatus() async {
    String? userId = await getUserId();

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
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(120),
        child: TopNav(action: "Cancel"),
      ),
      body: Container(
        width: double.infinity,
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
          children: [
            Text(
              textAlign: TextAlign.start,
              "Redeem for: ",
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ],
        ),
      ),
    );
  }
}
