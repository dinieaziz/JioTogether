import 'dart:ui';
import 'package:grpc/grpc.dart';
import 'package:jio_together/components/fab.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/pages/organisation/activity/create_activity.dart';
import 'package:jio_together/pages/organisation/activity/delete_activity.dart';
import 'package:jio_together/utils/helper.dart';
import 'package:jio_together/services/activity_service.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:intl/intl.dart';
import 'dart:convert';
import 'dart:convert';
import 'dart:typed_data';

class Activity {
  final String id;
  final String name;
  final String description;
  final int noParticipant;
  final int noVolunteers;
  final String startDate;
  final String endDate;
  final String startTime;
  final String endTime;
  final String locationName;
  final String locationLine1;
  final String locationLine2;
  final String locationPostal;
  final List<String> media;

  Activity({
    required this.id,
    required this.name,
    required this.description,
    required this.noParticipant,
    required this.noVolunteers,
    required this.startDate,
    required this.endDate,
    required this.startTime,
    required this.endTime,
    required this.locationName,
    required this.locationLine1,
    required this.locationLine2,
    required this.locationPostal,
    required this.media,
  });

  // Create a factory constructor to convert MongoDB data to Activity
  factory Activity.fromMap(Map<String, dynamic> data) {
    return Activity(
      id: data['_id']['\$oid'],
      name: data['name'],
      description: data['description'],
      noParticipant: data['noParticipant'],
      noVolunteers: data['noVolunteers'],
      startDate: data['startDate'],
      endDate: data['endDate'],
      startTime: data['startTime'],
      endTime: data['endTime'],
      locationName: data['locationName'],
      locationLine1: data['locationLine1'],
      locationLine2: data['locationLine2'],
      locationPostal: data['locationPostal'],
      media: data['media'] != null ? List<String>.from(data['media']) : [],
    );
  }
}

class ActivityCard extends StatelessWidget {
  final String id;
  final String name;
  final String location;
  final String postalCode;
  final int noParticipant;
  final int noVolunteers;
  final String startDate;
  final String endDate;
  final String startTime;
  final String endTime;
  final List<String> media;
  final void Function() onClick;

  const ActivityCard(
      {required this.id,
      required this.name,
      required this.location,
      required this.postalCode,
      required this.noParticipant,
      required this.noVolunteers,
      required this.startDate,
      required this.endDate,
      required this.startTime,
      required this.endTime,
      this.media = const [],
      required this.onClick});

  String formatDate(String dateStr) {
    try {
      DateTime date = DateFormat('dd-MM-yyyy').parse(dateStr);
      String formattedDate = DateFormat('d MMM, EEEE').format(date);
      return formattedDate;
    } catch (e) {
      print('Error parsing date: $e');
      return dateStr;
    }
  }

  String formatTime(String timeStr) {
    try {
      DateTime time = DateFormat('HH:mm').parse(timeStr);
      return DateFormat('h:mma').format(time);
    } catch (e) {
      print('Error parsing time: $e');
      return timeStr;
    }
  }

// Method to decode base64 string to bytes
  Uint8List? decodeBase64(String base64String) {
    try {
      return base64.decode(base64String);
    } catch (e) {
      print('Error decoding base64: $e');
      return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    final imageBytes = media.isNotEmpty && media.first.isNotEmpty
        ? decodeBase64(media.first)
        : null;
    return InkWell(
        onTap: onClick,
        child: Card(
          color: const Color(0xFFFFFEFD),
          child: Container(
            width: double.infinity,
            padding:
                const EdgeInsets.symmetric(horizontal: 14.0, vertical: 18.0),
            child: Row(
              children: [
                // Display image if available, else a placeholder
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: imageBytes != null
                      ? Image.memory(
                          imageBytes,
                          height: 80,
                          width: 80,
                          fit: BoxFit.cover,
                        )
                      : Image.asset(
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
                        '${formatDate(startDate)}\n${formatTime(startTime)} - ${formatTime(endTime)}',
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
        ));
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

      final activitiesList = allActivities.activities;

      // Iterating through the activities in the list
      for (var activityData in activitiesList) {
        Activity activity = Activity(
            id: activityData.id,
            name: activityData.name,
            description: activityData.description,
            noParticipant: activityData.noparticipants,
            noVolunteers: activityData.novolunteers,
            startDate: activityData.startdate,
            endDate: activityData.enddate,
            startTime: activityData.starttime,
            endTime: activityData.endtime,
            locationName: activityData.locationname,
            locationLine1: activityData.locationline1,
            locationLine2: activityData.locationline2,
            locationPostal: activityData.locationpostal,
            media: activityData.media ?? []);
        // Create ActivityCard widgets using the fetched data
        cards.add(
          ActivityCard(
            id: activity.id,
            name: activity.name,
            location: "${activity.locationLine1}, ${activity.locationLine2}",
            postalCode: activity.locationPostal,
            noParticipant: activity.noParticipant,
            noVolunteers: activity.noVolunteers,
            startDate: activity.startDate,
            endDate: activity.endDate,
            startTime: activity.startTime,
            endTime: activity.endTime,
            media: activity.media, // Pass media here
            onClick: () {
              print('Navigating to Edit Page....');
            },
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

  void _deleteActivity(String activityId) async {
    ClientChannel channel = await createActivityChannel();
    ActivityService activityService = ActivityService(channel);

    try {
      // Call the gRPC method to delete the activity
      await activityService.deleteActivity(activityId);

      // Remove the activity from the local list
      setState(() {
        _cards.removeWhere((card) => card.id == activityId);
      });

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Activity deleted successfully')),
      );
    } catch (error) {
      print("Error deleting activity: $error");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error deleting activity')),
      );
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
                    child: ListView.builder(
                      itemCount: _cards.length,
                      itemBuilder: (context, index) {
                        final card = _cards[index];
                        return Dismissible(
                          key: Key(card.id), // Use unique id for each item
                          direction: DismissDirection.endToStart,
                          background: Container(
                            color: Colors.red,
                            alignment: Alignment.centerRight,
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: const Icon(
                              Icons.delete,
                              color: Colors.white,
                            ),
                          ),
                          onDismissed: (direction) {
                            // Show Snackbar and perform delete
                            setState(() {
                              _deleteActivity(card.id);
                              _cards.removeAt(index);
                            });
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("${card.name} deleted"),
                                action: SnackBarAction(
                                  label: "Undo",
                                  textColor: Colors.white,
                                  onPressed: () {
                                    setState(() {
                                      _cards.insert(index, card);
                                    });
                                  },
                                ),
                              ),
                            );
                          },
                          child: card,
                        );
                      },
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
                                // SizedBox(
                                //   height: 50,
                                //   width: 160,
                                //   child: TextButton(
                                //     onPressed: () => Navigator.push(
                                //       context,
                                //       MaterialPageRoute(
                                //         builder: (context) =>
                                //             const CreateActivityPage(),
                                //       ),
                                //     ),
                                //     style: TextButton.styleFrom(
                                //       shape: RoundedRectangleBorder(
                                //         borderRadius: BorderRadius.circular(8),
                                //       ),
                                //     ),
                                //     child: Text(
                                //       "Create New",
                                //       style: Theme.of(context)
                                //           .textTheme
                                //           .bodySmall
                                //           ?.copyWith(
                                //               color: const Color(0xFF0C1619),
                                //               fontWeight: FontWeight.w500,
                                //               fontSize: 16),
                                //     ),
                                //   ),
                                // ),
                                // const Divider(
                                //     color: Color(0xFFDCDCDC), height: 4),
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
                                      "Create Activity",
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
