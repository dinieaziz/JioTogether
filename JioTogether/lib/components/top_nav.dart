import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:grpc/grpc.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/pages/gen_user/activity_list.dart';
import 'package:jio_together/pages/gen_user/points.dart';
import 'package:jio_together/pages/gen_user/profile.dart';
import 'package:jio_together/pages/organisation/dashboard.dart';
import 'package:jio_together/services/grpc/user/user.pb.dart';
import 'package:jio_together/services/user_service.dart';
import 'package:jio_together/utils/helper.dart';

class TopNav extends StatelessWidget {
  final String? action;
  final String? secondaryAction;
  final bool? allowBack;

  const TopNav({super.key, this.action, this.secondaryAction, this.allowBack});

  @override
  Widget build(BuildContext context) {
    chosenIcon(String chosenAction) {
      if (chosenAction == "Logout") {
        return Icons.logout;
      } else if (chosenAction == "Home") {
        return Icons.home_outlined;
      } else if (chosenAction == "Profile") {
        return Icons.account_circle_outlined;
      } else if (chosenAction == "Rewards") {
        return Icons.emoji_events_outlined;
      } else if (chosenAction == "Close") {
        return Icons.close;
      } else if (chosenAction == "Language") {
        return Icons.translate;
      } else if (chosenAction == "Cancel") {
        return Icons.cancel_outlined;
      }
    }

    void navigateToHome() async {
      // Get the role from shared preferences
      Widget nextPage = const LoginPage();

      final userId = await getUserId();

      ClientChannel channel = await createUserChannel();
      ProtoUser user = await UserService(channel).findOneUser(id: userId);

      print("User role: ${user.role}");
      nextPage =
          user.role == 2 ? const DashboardPage() : const ActivityListPage();

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => nextPage),
        (Route<dynamic> route) => false,
      );
    }

    void showLanguageSelector(
        {required BuildContext context, required Widget child}) {
      showCupertinoModalPopup<String>(
          context: context,
          builder: (BuildContext context) => child).then((String? value) {
        if (value != null) changeLocale(context, value);
      });
    }

    void _onActionSheetPress(BuildContext context) {
      showLanguageSelector(
        context: context,
        child: CupertinoActionSheet(
          title: Text(translate('language.selection.title')),
          message: Text(translate('language.selection.message')),
          actions: <Widget>[
            CupertinoActionSheetAction(
              child: Text(translate("English")),
              onPressed: () => Navigator.pop(context, 'en_SG'),
            ),
            CupertinoActionSheetAction(
              child: Text(translate("普通话")),
              onPressed: () => Navigator.pop(context, 'zh_SG'),
            ),
            CupertinoActionSheetAction(
              child: Text(translate('Melayu')),
              onPressed: () => Navigator.pop(context, 'ms_SG'),
            ),
            CupertinoActionSheetAction(
              child: Text(translate('தமிழ்')),
              onPressed: () => Navigator.pop(context, 'ta_SG'),
            ),
          ],
          cancelButton: CupertinoActionSheetAction(
            child: Text(translate('button.cancel')),
            isDefaultAction: true,
            onPressed: () => Navigator.pop(context, null),
          ),
        ),
      );
    }

    return Material(
      color: const Color(0xFFF6F5F8),
      child: Padding(
        padding: EdgeInsets.only(
            left: (allowBack == true) ? 10.0 : 28.0,
            right: 28.0,
            top: 20.0,
            bottom: 0.0),
        child: Container(
          height: 140,
          color: const Color(0xFFF6F5F8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (allowBack == true)
                SizedBox(
                  height: 140,
                  child: IconButton(
                    style: IconButton.styleFrom(
                      padding: const EdgeInsets.all(12),
                      shape: const CircleBorder(),
                    ),
                    icon: Icon(Icons.arrow_back,
                        size: 32,
                        color: Theme.of(context).colorScheme.tertiary),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ),
              Image.asset(
                'assets/logo.png',
                width: 120,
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
                        Icon(chosenIcon(secondaryAction!),
                            size: 28,
                            color: Theme.of(context).colorScheme.tertiary),
                        Text(translate("nav.${secondaryAction!.toLowerCase()}"),
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(
                                    fontSize: 14,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .tertiary)),
                      ],
                    ),
                    onPressed: () async {
                      if (secondaryAction == "Rewards") {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const PointsPage()),
                        );
                      } else if (secondaryAction == "Home") {
                        navigateToHome();
                      } else if (secondaryAction == "Language") {
                        _onActionSheetPress(context);
                      }
                    },
                  ),
                ),
              if (action != null)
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
                        Icon(chosenIcon(action!),
                            size: 28,
                            color: Theme.of(context).colorScheme.tertiary),
                        Text(translate("nav.${action!.toLowerCase()}"),
                            style: Theme.of(context)
                                .textTheme
                                .labelMedium
                                ?.copyWith(
                                    fontSize: 14,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .tertiary)),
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
                        navigateToHome();
                      } else if (action == "Profile") {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => const ProfilePage()),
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
