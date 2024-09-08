import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/utils/check_login.dart';
import 'package:flutter/material.dart';
import 'dart:async';

import 'package:shared_preferences/shared_preferences.dart';

class ActivityListPage extends StatefulWidget {
  const ActivityListPage({super.key});

  @override
  State<ActivityListPage> createState() {
    return _ActivityListPageState();
  }
}

class _ActivityListPageState extends State<ActivityListPage> {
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

    // User is logged in, retrieve the user's data

    // Get activites available
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).colorScheme.surface,
      child: Column(children: [
        // Navigation bar
        const SizedBox(height: 60.0),
        Row(children: [
          const SizedBox(width: 20.0),
          Text('Activities', style: Theme.of(context).textTheme.titleLarge),
          const Spacer(),
          ElevatedButton(
            onPressed: () => {
              showGeneralDialog(
                  barrierColor: Colors.black.withOpacity(0.5),
                  transitionBuilder: (context, a1, a2, widget) {
                    final curvedValue =
                        Curves.easeInOutBack.transform(a1.value) - 1.0;
                    return Transform(
                      transform: Matrix4.translationValues(
                          0.0, curvedValue * 200, 0.0),
                      child: Opacity(
                        opacity: a1.value,
                        child: AlertDialog(
                            shape: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(16.0)),
                            title: Row(children: [
                              Text('Me!!'),
                              const Spacer(),
                              IconButton(
                                icon: const Icon(Icons.close),
                                onPressed: () {
                                  Navigator.of(context).pop();
                                },
                              ),
                            ]),
                            content: SizedBox(
                              height: 300,
                              child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Name: John Doe',
                                      textAlign: TextAlign.left,
                                    ),
                                    Image.network(
                                        'https://pngimg.com/uploads/qr_code/qr_code_PNG34.png')
                                  ]),
                            )),
                      ),
                    );
                  },
                  transitionDuration: Duration(milliseconds: 200),
                  barrierDismissible: true,
                  barrierLabel: '',
                  context: context,
                  pageBuilder: (context, animation1, animation2) {
                    return const SizedBox.shrink();
                  })
            },
            style: ElevatedButton.styleFrom(
              elevation: 5,
              backgroundColor: Theme.of(context).secondaryHeaderColor,
              shape: const CircleBorder(),
            ),
            child: Text(
              "",
              style: Theme.of(context).textTheme.bodyMedium,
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
          const SizedBox(width: 20.0),
        ]),
      ]),
    );
  }
}
