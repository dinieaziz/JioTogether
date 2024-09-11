import 'dart:ui';

import 'package:grpc/grpc.dart';
import 'package:jio_together/components/fab.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/pages/organisation/activity/create_activity.dart';
import 'package:jio_together/pages/organisation/activity/delete_activity.dart';
import 'package:jio_together/utils/check_login.dart';
import 'package:jio_together/services/activity_service.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:intl/intl.dart';

class Activity {
  final String name;
  final String description;
  final int noParticipant;
  final int noVolunteers;
  final String startDate;
  final String endDate;
  // final String startTime;
  // final String endTime;
  final String locationName;
  final String locationLine1;
  final String locationLine2;
  final String locationPostal;
  final Object media;
  final Object tags;

  Activity({
    required this.name,
    required this.description,
    required this.noParticipant,
    required this.noVolunteers,
    required this.startDate,
    required this.endDate,
    // required this.startTime,
    // required this.endTime,
    required this.locationName,
    required this.locationLine1,
    required this.locationLine2,
    required this.locationPostal,
    required this.media,
    required this.tags,
  });

  // Create a factory constructor to convert MongoDB data to Activity
  factory Activity.fromMap(Map<String, dynamic> data) {
    return Activity(
      name: data['name'],
      description: data['description'],
      noParticipant: data['noParticipant'],
      noVolunteers: data['noVolunteers'],
      startDate: data['startDate'],
      endDate: data['endDate'],
      // startTime: data['startTime'],
      // endTime: data['endTime'],
      locationName: data['locationName'],
      locationLine1: data['locationLine1'],
      locationLine2: data['locationLine2'],
      locationPostal: data['locationPostal'],
      media: data['media'],
      tags: data['tags'],
    );
  }
}

// Temp mock object for Activity class
// List<Activity> activities = [
//   Activity(
//     name: "Crochet Workshop",
//     description: "Learn the art of crochet in a fun and relaxing environment.",
//     noParticipant: 20,
//     noVolunteers: 5,
//     startDate: "2024-09-10",
//     endDate: "2024-09-10",
//     startTime: "14:00",
//     endTime: "18:00",
//     locationName: "Fei Yue Active Ageing Centre",
//     locationLine1: "107 Commonwealth Crescent",
//     locationLine2: "#01-230",
//     locationPostal: "140107",
//     media: {},
//     tags: {},
//   ),
//   Activity(
//     name: "Sewing Class",
//     description: "Join our sewing class and create simple projects.",
//     noParticipant: 30,
//     noVolunteers: 7,
//     startDate: "2024-09-11",
//     endDate: "2024-09-11",
//     startTime: "09:00",
//     endTime: "18:00",
//     locationName: "NTUC Health Active Ageing Centre",
//     locationLine1: "817 Jurong West Street 81",
//     locationLine2: "",
//     locationPostal: "640817",
//     media: {},
//     tags: {},
//   ),
//   Activity(
//     name: "Dominos Tournament",
//     description: "A friendly dominos tournament for seniors.",
//     noParticipant: 25,
//     noVolunteers: 6,
//     startDate: "2024-09-12",
//     endDate: "2024-09-12",
//     startTime: "09:00",
//     endTime: "18:00",
//     locationName: "NTUC Health Active Ageing Centre",
//     locationLine1: "691C Woodlands Drive 73",
//     locationLine2: "",
//     locationPostal: "733691",
//     media: {},
//     tags: {},
//   ),
//   Activity(
//     name: "Chair Yoga",
//     description: "Gentle chair yoga for flexibility and relaxation.",
//     noParticipant: 40,
//     noVolunteers: 8,
//     startDate: "2024-09-13",
//     endDate: "2024-09-13",
//     startTime: "09:00",
//     endTime: "18:00",
//     locationName: "NTUC Health Active Ageing Centre",
//     locationLine1: "662A Jurong West Street 64",
//     locationLine2: "",
//     locationPostal: "641662",
//     media: {},
//     tags: {},
//   ),
//   Activity(
//     name: "Tai Chi for Seniors",
//     description: "Improve balance and strength with Tai Chi.",
//     noParticipant: 35,
//     noVolunteers: 10,
//     startDate: "2024-09-14",
//     endDate: "2024-09-14",
//     startTime: "09:00",
//     endTime: "18:00",
//     locationName: "All Saints Silver Lifestyle Club",
//     locationLine1: "674 Yishun Avenue 4",
//     locationLine2: "#01-11",
//     locationPostal: "760674",
//     media: {},
//     tags: {},
//   ),
//   Activity(
//     name: "Art & Craft",
//     description: "Create beautiful art pieces with simple materials.",
//     noParticipant: 30,
//     noVolunteers: 9,
//     startDate: "2024-09-15",
//     endDate: "2024-09-15",
//     startTime: "09:00",
//     endTime: "18:00",
//     locationName: "GoodLife Studio",
//     locationLine1: "333B Yishun Street 31",
//     locationLine2: "#01-183",
//     locationPostal: "762333",
//     media: {},
//     tags: {},
//   ),
//   Activity(
//     name: "Bingo Night",
//     description: "Join us for a fun evening of bingo games.",
//     noParticipant: 25,
//     noVolunteers: 4,
//     startDate: "2024-09-16",
//     endDate: "2024-09-16",
//     startTime: "09:00",
//     endTime: "18:00",
//     locationName: "Brahm Centre",
//     locationLine1: "148 Simei Street 1",
//     locationLine2: "#01-121",
//     locationPostal: "520148",
//     media: {},
//     tags: {},
//   ),
//   Activity(
//     name: "Knitting Circle",
//     description: "Relax and knit with friends in a cozy setting.",
//     noParticipant: 40,
//     noVolunteers: 12,
//     startDate: "2024-09-17",
//     endDate: "2024-09-17",
//     startTime: "09:00",
//     endTime: "18:00",
//     locationName: "Thong Kheng Active Ageing Centre",
//     locationLine1: "3 Jalan Bukit Merah",
//     locationLine2: "#01-5070",
//     locationPostal: "150003",
//     media: {},
//     tags: {},
//   ),
// ];

class ActivityCard extends StatelessWidget {
  final String name;
  final String location;
  final String postalCode;
  final int noParticipant;
  final int noVolunteers;
  final String startDate;
  final String endDate;
  // final String startTime;
  // final String endTime;

  const ActivityCard({
    required this.name,
    required this.location,
    required this.postalCode,
    required this.noParticipant,
    required this.noVolunteers,
    required this.startDate,
    required this.endDate,
    // todo: add time
    // required this.startTime,
    // required this.endTime,
  });

  String formatDate(String dateStr) {
    DateTime date = DateTime.parse(dateStr);
    String formattedDate = DateFormat('d MMM, EEEE').format(date);
    return formattedDate;
  }

// String formatTime(String timeStr) {
//     DateTime time = DateFormat('HH:mm').parse(timeStr);
//     return DateFormat('h:mma').format(time);
//   }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: const Color(0xFFFFFEFD),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 18.0),
        child: Row(
          children: [
            // add img
            ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.asset(
                'assets/activity_image.png',
                height: 80,
                width: 80,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: const Color(0xFFFF3F25),
                          fontWeight: FontWeight.w500,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    formatDate(
                        startDate), //\n${formatTime(startTime)} - ${formatTime(endTime)}
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: const Color(0xFF0C1619),
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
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

class ManageActivityPage extends StatefulWidget {
  const ManageActivityPage({super.key});

  @override
  State<ManageActivityPage> createState() {
    return _ManageActivityPageState();
  }
}

class _ManageActivityPageState extends State<ManageActivityPage> {
  List<ActivityCard> _cards = [];
  bool _isLoading = true;
  bool _showActionModal = false;

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();

    // check for activities
    _fetchAllActivitiesEntries();
  }

  void _fetchAllActivitiesEntries() async {
    ClientChannel channel = await createActivityChannel();
    ActivityService activityService = ActivityService(channel);

    List<ActivityCard> cards = [];

    try {
      // Call the gRPC method to get activities from MongoDB
      final allActivities = await activityService.findAllActivities();

      // Assuming 'activities' is the list field inside the 'Activities' object
      final activitiesList = allActivities.activities;

      // Iterating through the activities in the list
      for (var activityData in activitiesList) {
        Activity activity = Activity(
          name: activityData.name,
          description: activityData.description,
          noParticipant: activityData.noparticipants,
          noVolunteers: activityData.novolunteers,
          startDate: activityData.startdate,
          endDate: activityData.enddate,
          // startTime: activityData.starttime,
          // endTime: activityData.endtime,
          locationName: activityData.locationname,
          locationLine1: activityData.locationline1,
          locationLine2: activityData.locationline2,
          locationPostal: activityData.locationpostal,
          media: activityData.media ?? {},
          tags: activityData.tags ?? {},
        );

        // Create ActivityCard widgets using the fetched data
        cards.add(
          ActivityCard(
            name: activity.name,
            location: "${activity.locationLine1}, ${activity.locationLine2}",
            postalCode: activity.locationPostal,
            noParticipant: activity.noParticipant,
            noVolunteers: activity.noVolunteers,
            startDate: activity.startDate,
            endDate: activity.endDate,
            // startTime: activity.startTime,
            // endTime: activity.endTime,
          ),
        );
      }

      // Set the state with the fetched activities and stop loading
      if (mounted) {
        setState(() {
          _cards = List<ActivityCard>.from(cards);
          _isLoading = false;
        });
      }
    } catch (error) {
      print("Error fetching activities: $error");

      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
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
        child: TopNav(action: "Home"),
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
              "Manage Activities",
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 18),
            _isLoading
                ? Container(
                    padding: const EdgeInsets.only(top: 16),
                    child: const Center(child: CircularProgressIndicator()),
                  )
                : Flexible(
                    child: SingleChildScrollView(
                      child: Column(
                        children: _cards,
                      ),
                    ),
                  ),
            const SizedBox(
              height: 30,
            ),
          ],
        ),
      ),
      floatingActionButton: Align(
        alignment: const Alignment(0.95, 0.95),
        child: Stack(alignment: const Alignment(1.0, 1.0), children: [
          Transform.translate(
            offset: const Offset(0, -70.0),
            child: _showActionModal
                ? ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(
                        sigmaX: 2.0,
                        sigmaY: 2.0,
                      ),
                      child: Material(
                        color: Colors.white.withOpacity(0.6),
                        elevation: 20,
                        child: Container(
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.5),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: SizedBox(
                            height: 120,
                            width: 160,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(
                                  height: 50,
                                  width: 160,
                                  child: TextButton(
                                    onPressed: () => Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const CreateActivityPage(),
                                      ),
                                    ),
                                    style: TextButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    child: Text(
                                      "Create New",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                              color: const Color(0xFF0C1619),
                                              fontWeight: FontWeight.w500,
                                              fontSize: 16),
                                    ),
                                  ),
                                ),
                                const Divider(
                                    color: Color(0xFFDCDCDC), height: 4),
                                SizedBox(
                                  height: 50,
                                  width: 160,
                                  child: TextButton(
                                    onPressed: () => Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const CreateActivityPage(),
                                      ),
                                    ),
                                    style: TextButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    child: Text(
                                      "Delete Activity",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                              color: const Color(0xFF0C1619),
                                              fontWeight: FontWeight.w500,
                                              fontSize: 16),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  )
                : null,
          ),
          RotatingButton(
            action: () => {
              setState(() {
                _showActionModal = !_showActionModal;
              })
            },
            isModalVisible: _showActionModal,
          ),
        ]),
      ),
    );
  }
}
