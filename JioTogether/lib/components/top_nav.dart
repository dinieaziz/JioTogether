import 'package:flutter/material.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/pages/organisation/dashboard.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TopNav extends StatelessWidget {
  final String action;

  const TopNav({super.key, required this.action});

  @override
  Widget build(BuildContext context) {
    chosenIcon() {
      if (action == "Logout") {
        return Icons.logout;
      } else if (action == "Home") {
        return Icons.home_outlined;
      } else {
        return Icons.close;
      }
    }

    return Material(
      color: const Color(0xFFF6F5F8),
      child: Padding(
        padding: const EdgeInsets.only(
            left: 28.0, right: 28.0, top: 20.0, bottom: 0.0),
        child: Container(
          height: 140,
          color: const Color(0xFFF6F5F8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "JioTogether",
                style: Theme.of(context).textTheme.displayMedium,
              ),
              const Spacer(),
              SizedBox(
                height: 140,
                child: IconButton(
                  style: IconButton.styleFrom(
                    padding: const EdgeInsets.all(12),
                    shape: const CircleBorder(),
                  ),
                  icon: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(chosenIcon(),
                          color: Theme.of(context).colorScheme.tertiary),
                      Text(action,
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(
                                  color:
                                      Theme.of(context).colorScheme.tertiary)),
                    ],
                  ),
                  onPressed: () async {
                    if (action == "Logout") {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const LoginPage()),
                        (Route<dynamic> route) => false,
                      );
                      // Remove from shared preferences
                      final SharedPreferences prefs =
                          await SharedPreferences.getInstance();
                      prefs.remove('userid');
                    } else if (action == "Home") {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const DashboardPage()),
                        (Route<dynamic> route) => false,
                      );
                    } else {
                      Navigator.pop(context);
                    }
                  },
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
