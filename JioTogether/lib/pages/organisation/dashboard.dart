import 'dart:convert';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:grpc/grpc.dart';
import 'package:intl/intl.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/pages/organisation/activity/manage_activity.dart';
import 'package:jio_together/pages/organisation/rewards/manage_rewards.dart';
import 'package:jio_together/pages/organisation/scanner.dart';
import 'package:jio_together/pages/organisation/view_insights.dart';
import 'package:jio_together/services/activity_service.dart';
import 'package:jio_together/services/ai_service.dart';
import 'package:jio_together/services/grpc/activity/activity.pb.dart';
import 'package:jio_together/services/grpc/user/user.pb.dart';
import 'package:jio_together/services/user_service.dart';
import 'package:jio_together/utils/helper.dart';
import 'package:flutter/material.dart';
import 'dart:async';

class ActionCard extends StatelessWidget {
  final Color color;
  final Color splashColor;
  final String text;
  final VoidCallback action;
  final String imagePath;

  const ActionCard({
    super.key,
    required this.color,
    required this.splashColor,
    required this.text,
    required this.action,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        splashColor: splashColor,
        onTap: action,
        child: Stack(
          children: [
            SizedBox(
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
            SizedBox(
              height: (MediaQuery.of(context).size.height - 434) / 2 - 90,
              width: (MediaQuery.of(context).size.width - 72) / 2,
              child: Padding(
                padding: const EdgeInsets.only(top: 28.0),
                child: Center(
                  child: Image.asset(
                    scale: 1.3,
                    imagePath,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
          ],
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
  ProtoUser? user;

  String _organisation = "";
  String _greeting = "";

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<ProtoUser?> _fetchUserData(userId) async {
    // Get user data
    ClientChannel channel = await createUserChannel();
    try {
      user = await UserService(channel).findOneUser(id: userId);

      if (user != null) {
        setState(() {
          _organisation = user!.firstname;
        });
      }
      return user;
    } catch (e) {
      print('Fetching user failed: $e');
    } finally {
      channel.shutdown();
    }

    return null;
  }

  bool popupLoading = false;

  Future<void> _getInsights(
      String email, String username, bool? download) async {
    // Start the service

    Map<String, dynamic>? response;
    try {
      response = await AiService().getInsights(username, email);

      if (response == null) {
        // Show error message
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Failed to get insights'),
          ),
        );
      } else {
        // Show success message

        if (download == true) {
          // Get current date
          final now = DateTime.now();
          final formatter = DateFormat('dd-MM-yyyy');
          final filename = 'insights_${formatter.format(now)}.xlsx';

          Uint8List byteData = base64.decode(response["data"]);
          // Save the file
          await FilePicker.platform.saveFile(
            dialogTitle: 'Please select a file location',
            fileName: filename,
            bytes: byteData,
          );
        }

        setState(() {
          popupLoading = false;
        });

        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Insights sent to email'),
          ),
        );

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ViewInsightsPage(
                stats: response?["statistics"],
                wordcloud: response?["wordcloud"]),
          ),
        );
      }
    } catch (e) {
      print(e);
    } finally {
      if (mounted) {
        setState(() {
          popupLoading = false;
        });
      }
    }
  }

  Future<void> _getEmailAndUsername() async {
    String? userId = await getUserId();
    user = await _fetchUserData(userId!);

    final popupFormKey = GlobalKey<FormState>();
    final emailController = TextEditingController(text: user?.email);
    final usernameController = TextEditingController(text: user?.username);
    bool? checkedValue = false;

    await showDialog<void>(
        context: context,
        builder: (context) {
          return StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
            return AlertDialog(
                backgroundColor: Theme.of(context).colorScheme.secondary,
                title: Text('Confirm your details',
                    style: Theme.of(context).textTheme.bodyLarge),
                content: Stack(
                  clipBehavior: Clip.none,
                  children: <Widget>[
                    Form(
                      key: popupFormKey,
                      autovalidateMode: AutovalidateMode.disabled,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: TextFormField(
                              controller: usernameController,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Username is required.';
                                }
                                return null;
                              },
                              cursorColor:
                                  Theme.of(context).colorScheme.onPrimary,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                  ),
                              decoration: InputDecoration(
                                label: Text('Username',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .primary,
                                        )),
                                hintStyle: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(color: const Color(0xFFAEAEAE)),
                                fillColor: const Color(0xFFFFFFFF),
                                filled: true,
                                hintText: 'Username',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(
                                    width: 0,
                                    style: BorderStyle.none,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(8),
                            child: TextFormField(
                              controller: emailController,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'E-mail is required.';
                                }
                                return null;
                              },
                              cursorColor:
                                  Theme.of(context).colorScheme.onPrimary,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color:
                                        Theme.of(context).colorScheme.primary,
                                  ),
                              decoration: InputDecoration(
                                label: Text('Email',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .primary,
                                        )),
                                hintStyle: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(color: const Color(0xFFAEAEAE)),
                                fillColor: const Color(0xFFFFFFFF),
                                filled: true,
                                hintText: 'Email',
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(
                                    width: 0,
                                    style: BorderStyle.none,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          CheckboxListTile(
                            title: Text('Download',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color:
                                          Theme.of(context).colorScheme.primary,
                                    )),
                            value: checkedValue,
                            onChanged: (newValue) {
                              setState(() {
                                checkedValue = newValue;
                              });
                            },
                            controlAffinity: ListTileControlAffinity
                                .leading, //  <-- leading Checkbox
                          )
                        ],
                      ),
                    ),
                  ],
                ),
                actions: popupLoading
                    ? <Widget>[
                        const Center(
                          child: CircularProgressIndicator(),
                        )
                      ]
                    : <Widget>[
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop();
                          },
                          child: const Text('Cancel',
                              style: TextStyle(fontWeight: FontWeight.w500)),
                        ),
                        TextButton(
                          onPressed: () {
                            if (popupFormKey.currentState!.validate()) {
                              FocusScope.of(context).unfocus();

                              setState(() {
                                popupLoading = true;
                              });

                              _getInsights(emailController.text,
                                  usernameController.text, checkedValue);
                            }
                          },
                          child: const Text('Send e-mail',
                              style: TextStyle(fontWeight: FontWeight.w500)),
                        ),
                      ]);
          });
        });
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

    // User is logged in, retrieve the user's data
    await _fetchUserData(userId.toString());

    if (user == null) {
      // Invalid user
      removePref();

      // Navigate to the LoginPage and clear the navigation stack
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
        (Route<dynamic> route) => false,
      );
    }

    TimeOfDay currentTime = TimeOfDay.now();
    String greeting;
    // Set greetings based on hour of the day
    if (currentTime.hour >= 5 && currentTime.hour < 12) {
      greeting = 'Good Morning';
    } else if (currentTime.hour >= 12 && currentTime.hour < 17) {
      greeting = 'Good Afternoon';
    } else if (currentTime.hour >= 17 && currentTime.hour < 21) {
      greeting = 'Good Evening';
    } else {
      greeting = 'Late night owl 🦉';
    }

    if (mounted) {
      setState(() {
        _greeting = greeting;
      });
    }
  }

  Future<ProtoActivity?> _getCurrentActivity(String organisationId) async {
    // Get current activity
    final organisationId = await getUserId();

    ClientChannel channel = await createActivityChannel();
    ActivityService activityService = ActivityService(channel);
    final activities =
        await activityService.findAllActivities(organiserid: organisationId);

    final now = DateTime.now();
    final formatter = DateFormat('dd-MM-yyyy');
    DateTime nowDate = DateTime(now.year, now.month, now.day);

    for (var activity in activities.activities) {
      final startDate = formatter.parse(activity.startdate);
      final endDate = formatter.parse(activity.enddate);

      // now before start , activity havent start
      // now after end, activity ended
      if ((nowDate.isBefore(startDate) || nowDate.isAfter(endDate))) {
        continue;
      }

      // Check if the activity's organiser is the current organisation
      if (activity.organiserid == organisationId) {
        return activity;
      }
    }

    return null;
  }

  _registerParticipant() async {
    /* When organisation clicks this, check that there is an ongoing activity */

    // Get orgnaization ID from shared preferences
    final String organisationId = getUserId().toString();

    final activity = await _getCurrentActivity(organisationId);

    final String activityName = activity?.name ?? "";
    final String activityStartDate = activity?.startdate ?? "";
    final String activityEndDate = activity?.enddate ?? "";
    final String activityId = activity?.id ?? "";

    // Open dialog if there is an ongoing activity
    if (mounted) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Register Participant",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onPrimary)),
            content: activity == null
                ? Text(
                    "No ongoing activity found!",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onPrimary),
                  )
                : RichText(
                    text: TextSpan(
                      style: DefaultTextStyle.of(context).style,
                      children: <TextSpan>[
                        TextSpan(
                            text: "Confirm registering for activity: ",
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onPrimary)),
                        TextSpan(
                            text: jsonDecode(activityName)['en'],
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .tertiary)),
                        TextSpan(
                            text: ' from ',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .onPrimary)),
                        TextSpan(
                            text: activityStartDate,
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .tertiary)),
                        TextSpan(
                            text: ' to ',
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .tertiary)),
                        TextSpan(
                            text: activityEndDate,
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: Theme.of(context)
                                        .colorScheme
                                        .tertiary)),
                      ],
                    ),
                  ),
            actions: activity == null
                ? <Widget>[
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: const Text('Ok',
                          style: TextStyle(fontWeight: FontWeight.w500)),
                    ),
                  ]
                : <Widget>[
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
              _greeting,
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(color: Theme.of(context).colorScheme.onPrimary),
            ),
            Text(
              _organisation,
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
            Expanded(
              child: Wrap(
                spacing: 16,
                runSpacing: 16,
                children: [
                  ActionCard(
                    color: const Color(0xFF6EB6FE),
                    splashColor: const Color(0xFF6CB2FF),
                    text: "Register Participant",
                    action: _registerParticipant,
                    imagePath: 'assets/register_participant.png',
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
                    imagePath: 'assets/manage_activities.png',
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
                    imagePath: 'assets/manage_rewards.png',
                  ),
                  ActionCard(
                    color: const Color(0xFFFFAD5A),
                    splashColor: const Color(0xFFEBA15D),
                    text: "View Insights",
                    action: _getEmailAndUsername,
                    imagePath: 'assets/view_insights.png',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
