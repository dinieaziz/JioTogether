import 'dart:io';

import 'package:flutter/services.dart';
import 'package:grpc/grpc.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/components/activity_card_gen_user.dart';
import 'package:jio_together/pages/common/login.dart';

import 'package:jio_together/services/activity_service.dart';
import 'package:jio_together/services/grpc/activity/activity.pb.dart';
import 'package:jio_together/services/grpc/user/user.pb.dart';
import 'package:jio_together/services/user_service.dart';
import 'package:jio_together/utils/check_login.dart';
import 'package:flutter/material.dart';
import 'dart:async';

class ActivityListPage extends StatefulWidget {
  const ActivityListPage({super.key});

  @override
  State<ActivityListPage> createState() {
    return _ActivityListPageState();
  }
}

class _ActivityListPageState extends State<ActivityListPage> {
  String? userId;

  String? _name;
  bool _isLoading = true;
  List<ActivityCard> _activities = [];

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<ProtoUser?> _fetchUserData(userId) async {
    // Get user data
    try {
      print('Fetching user data');
      ClientChannel channel = await createChannel();

      ProtoUser user = await UserService(channel).findOneUser(userId);
      print(user.firstname);
      setState(() {
        _name = user.firstname;
      });

      print('User data fetched: ${user.firstname}');

      return user;
    } catch (e) {
      print('Fetching user failed: $e');
    }

    return null;
  }

  Future<Activities?> _fetchActivities() async {
    // Get user data
    try {
      print('Fetching activities');

      ClientChannel channel = await createActivityChannel();
      ActivityService activityService = ActivityService(channel);
      Activities activities = await activityService.findAllActivities();

      return activities;
    } catch (e) {
      print('Fetching activities failed: $e');
    }

    return null;
  }

  Future<void> _checkLoginStatus() async {
    userId = await getUserId();
    List<ActivityCard> cards = [];

    if (userId == null) {
      // Navigate to the LoginPage and clear the navigation stack
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
        (Route<dynamic> route) => false,
      );
    }

    // User is logged in, retrieve the user's data
    ProtoUser? currUser = await _fetchUserData(userId);
    if (currUser == null) {
      // Navigate to the LoginPage and clear the navigation stack
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
        (Route<dynamic> route) => false,
      );
    }

    // Get nearby activites available
    Activities? activities = await _fetchActivities();

    if (activities == null) {
      // No activities
      setState(() {
        _isLoading = false;
      });
    } else {
      for (int i = activities.activities.length - 1; i >= 0; i--) {
        ProtoActivity activity = activities.activities[i];

        // TODO: Get nearest activities
        print(activity.name);
        String location = activity.locationname;

        // cards.add(
        //   ActivityCard(
        //     name: activity.name,
        //     location: activity.locationname,
        //     startDate: activity.startdate,
        //     startTime: activity.starttime,
        //     endTime: activity.endtime,
        //     organiser: activity.organiser,
        //   ),
        // );
      }
      setState(() {
        _isLoading = false;
        _activities = cards;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(120),
        child: TopNav(action: "Logout"),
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
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              "Hi $_name",
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onPrimary, fontSize: 38),
            ),
            Text(
              "What activity would you like to participate in?",
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onPrimary, fontSize: 20),
            ),
            const SizedBox(height: 20),
            Text(
              "Nearby Activities",
              style: Theme.of(context)
                  .textTheme
                  .bodyLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _isLoading
                ? Container(
                    padding: const EdgeInsets.only(top: 16),
                    child: const CircularProgressIndicator(),
                  )
                : Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: _activities,
                      ),
                    ),
                  )
          ],
        ),
      ),
    );
  }
}
