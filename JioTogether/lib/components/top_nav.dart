import 'package:flutter/material.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/pages/gen_user/points.dart';
import 'package:jio_together/pages/organisation/dashboard.dart';
import 'package:jio_together/utils/helper.dart';

class TopNav extends StatelessWidget {
  final String action;
  final String? secondaryAction;

  const TopNav({super.key, required this.action, this.secondaryAction});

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

    secondaryIcon() {
      if (secondaryAction == "My Rewards") {
        return Icons.emoji_events_outlined;
      } else {
        return null;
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
              if (secondaryAction != null)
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
                        Icon(secondaryIcon()!,
                            color: Theme.of(context).colorScheme.tertiary),
                        Text(translate("nav.${secondaryAction!}"),
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(
                                    fontSize: 10,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .tertiary)),
                      ],
                    ),
                    onPressed: () async {
                      if (secondaryAction == "My Rewards") {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const PointsPage()),
                        );
                      }
                    },
                  ),
                ),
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
                      Text(translate("nav.${action.toLowerCase()}"),
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(
                                  fontSize: 10,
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
                      removePref();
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
