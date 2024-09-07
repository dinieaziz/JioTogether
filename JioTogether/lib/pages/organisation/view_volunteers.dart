// TODO: View Volunteers page

import 'package:jio_together/pages/login.dart';
import 'package:jio_together/utils/check_login.dart';
import 'package:flutter/material.dart';
import 'dart:async';

class ViewVolunteersPage extends StatefulWidget {
  const ViewVolunteersPage({super.key});

  @override
  State<ViewVolunteersPage> createState() {
    return _ViewVolunteersPageState();
  }
}

class _ViewVolunteersPageState extends State<ViewVolunteersPage> {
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
    return Material();
  }
}
