import 'package:flutter/material.dart';
import 'dart:convert';
import 'dart:typed_data';
import 'package:grpc/grpc.dart';
import 'package:jio_together/pages/gen_user/activity_list.dart';
import 'package:jio_together/pages/gen_user/contact.dart';
import 'package:jio_together/pages/gen_user/view_qr.dart';
import 'package:jio_together/services/user_service.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/login.dart';

import 'package:jio_together/utils/helper.dart';
import 'package:jio_together/services/activity_service.dart';
import 'package:jio_together/services/grpc/activity/activity.pb.dart';
import 'dart:async';
import 'package:intl/intl.dart';
import 'package:jio_together/services/grpc/protobuf/timestamp.pb.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:geolocator/geolocator.dart';

// Method to decode base64 string to bytes
Uint8List? decodeBase64(String base64String) {
  try {
    return base64.decode(base64String);
  } catch (e) {
    print('Error decoding base64: $e');
    return null;
  }
}

class ActivityDetailsPage extends StatefulWidget {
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
  final List<String> tags;
  final String organiserId;
  final String description;

  const ActivityDetailsPage(
      {super.key,
      required this.id,
      required this.name,
      required this.location,
      required this.postalCode,
      required this.noParticipant,
      required this.noVolunteers,
      required this.startDate,
      required this.endDate,
      required this.startTime,
      required this.endTime,
      required this.media,
      required this.tags,
      required this.organiserId,
      required this.description});

  @override
  State<ActivityDetailsPage> createState() {
    return _ActivityDetailsPageState();
  }
}

class _ActivityDetailsPageState extends State<ActivityDetailsPage> {
  String? _organiserFirstName;
  bool hasRSVPed = false;
  bool hasVolunteered = false;

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
    _fetchOrganiserDetails();
    _checkUserActivityStatus();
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

  Future<void> _checkUserActivityStatus() async {
    try {
      String? userId = await getUserId();
      if (userId == null) return;

      // Fetch all user activities for the current activity
      ClientChannel channel = await createActivityChannel();
      final activityService = ActivityService(channel);
      final userActivities = await activityService.findAllUserActivities(
        userid: userId,
        activityid: widget.id,
      );

      // Determine if the user has already RSVPed or volunteered
      for (var activity in userActivities.useractivities) {
        if (activity.status == 1) {
          hasRSVPed = true;
        } else if (activity.status == 2) {
          hasVolunteered = true;
        }
      }

      // Update UI
      setState(() {});
    } catch (e) {
      print("Failed to fetch user activities: $e");
    }
  }

  Future<void> _deleteUserActivity() async {
    ClientChannel channel = await createActivityChannel();
    final activityService = ActivityService(channel);
    try {
      String? userId = await getUserId();
      if (userId == null) return;
      print("userID: $userId");
      print("Acitivity ID:\n");
      print(widget.id);

      await activityService.deleteUserActivity(
        userid: userId,
        activityid: widget.id,
      );
      // Update UI
      setState(() {});

      // Show success dialog
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(
              "Activity Deleted",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
            ),
            content: Text(
              'Your activity has been deleted successfully!',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
            ),
            actions: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Close the dialog
                  Navigator.of(context).pop();
                },
                child: const Text(
                  'OK',
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
              ),
            ],
          );
        },
      );
    } catch (e) {
      print("Failed to delete user activity: $e");

      // Show failure dialog
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(
              "Error",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
            ),
            content: Text(
              'Failed to delete the activity. Please try again later.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
            ),
            actions: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Close the dialog
                },
                child: const Text(
                  'OK',
                  style: TextStyle(fontWeight: FontWeight.w500),
                ),
              ),
            ],
          );
        },
      );
    }
  }

// Method to get current location and navigate using Google Maps
  Future<void> _openGoogleMaps(String postalCode) async {
    try {
      // Check if location services are enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        print('Location services are disabled.');
        return;
      }

      // Check location permission
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          print('Location permission denied.');
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        print('Location permissions are permanently denied.');
        return;
      }

      // Get current position
      Position position = await Geolocator.getCurrentPosition(
          desiredAccuracy: LocationAccuracy.high);

      // Google Maps URL with navigation from current location
      String googleMapsUrl =
          'https://www.google.com/maps/dir/?api=1&origin=${position.latitude},${position.longitude}&destination=$postalCode&travelmode=driving';

      if (await canLaunchUrl(Uri.parse(googleMapsUrl))) {
        await launchUrl(Uri.parse(googleMapsUrl));
      } else {
        print('Could not launch the map.');
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  //get firstname by organisation id
  Future<void> _fetchOrganiserDetails() async {
    ClientChannel channel = await createUserChannel();
    final userService = UserService(channel);
    try {
      print('hello testing id\n');
      print(widget.organiserId);
      final user = await userService.findOneUser(id: widget.organiserId);
      setState(() {
        _organiserFirstName = user.firstname;
      });
    } catch (e) {
      print("Failed to fetch organiser details: $e");
    }
  }

  String formatTitleDate(String dateStr) {
    try {
      DateTime date = DateFormat('dd-MM-yyyy').parse(dateStr);
      String formattedDate = DateFormat('d MMMM yyyy, EEEE').format(date);
      return formattedDate;
    } catch (e) {
      print('Error parsing date: $e');
      return dateStr;
    }
  }

  String formatDate(String dateStr) {
    try {
      DateTime date = DateFormat('dd-MM-yyyy').parse(dateStr);
      String formattedDate = DateFormat('d MMMM, EEEE').format(date);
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

  Future<void> _handleUserActivity(int status) async {
    try {
      // Get the user ID, ensure the user is logged in.
      String? userId = await getUserId();
      if (userId == null) {
        // Navigate to login if not logged in
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const LoginPage()),
          (Route<dynamic> route) => false,
        );
        return;
      }

      // Establish gRPC connection
      ClientChannel channel = await createActivityChannel();
      final activityService = ActivityService(channel);

      // Create a new gRPC UserActivity instance
      final newUserActivity = UserActivity(
        userid: userId,
        activityid: widget.id,
        datetime: Timestamp.fromDateTime(DateTime.now()),
        status: status,
        rating:
            123, // Status passed as a parameter (1 for RSVP, 2 for Volunteer)
      );

      print('Testing New User Activity: ');
      print(newUserActivity);

      // Call gRPC to create the UserActivity
      final createdUserActivity =
          await activityService.createUserActivity(newUserActivity);
      print('Created UserActivity: $createdUserActivity');

      // Show success dialog
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(
              status == 1
                  ? "RSVP Successful"
                  : "Volunteer Registration Successful",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onPrimary),
            ),
            content: Text(
              status == 1
                  ? 'You have successfully RSVPed for the event!'
                  : 'You have successfully signed up as a volunteer!',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onPrimary),
            ),
            actions: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Close the dialog
                  Navigator.of(context).pop();
                },
                child: const Text('Continue',
                    style: TextStyle(fontWeight: FontWeight.w500)),
              ),
            ],
          );
        },
      );
    } catch (e) {
      print('Error creating UserActivity: $e');

      // Show failure dialog
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(
              "Error",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onPrimary),
            ),
            content: Text(
              'Failed to complete the action. Please try again later.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onPrimary),
            ),
            actions: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Close the dialog
                },
                child: const Text('OK',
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
    Uint8List? imageBytes =
        widget.media.isNotEmpty ? decodeBase64(widget.media[0]) : null;

    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(120),
        child: TopNav(action: "Cancel"),
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 28.0, vertical: 0.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (imageBytes != null)
                          Padding(
                            padding: const EdgeInsets.only(top: 16.0),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(12.0),
                              child: Image.memory(imageBytes,
                                  fit: BoxFit.cover,
                                  height: 200,
                                  width: double.infinity),
                            ),
                          ),

                        const SizedBox(height: 16.0),
                        Text(
                          formatTitleDate(widget.startDate),
                          style: const TextStyle(
                              fontSize: 16, color: Colors.black54),
                        ),
                        Text(
                          widget.name,
                          style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.redAccent),
                        ),
                        Row(
                          children: [
                            InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => ContactPage(
                                            organisationId: widget.organiserId,
                                          )),
                                );
                              },
                              child: Text(
                                'By $_organiserFirstName',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            const Icon(Icons.verified,
                                color: Colors.blue, size: 10),
                            const Spacer(),
                          ],
                        ),
                        const SizedBox(height: 16.0),
                        const Text(
                          "About This Event",
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.description,
                          style: const TextStyle(
                              fontSize: 16, color: Colors.black),
                        ),
                        const SizedBox(height: 16.0),
                        const Text(
                          "Date and Time",
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black),
                        ),
                        Text(
                          "${formatDate(widget.startDate)}",
                          style: const TextStyle(
                              fontSize: 16, color: Colors.black),
                        ),
                        Text(
                          "${formatTime(widget.startTime)} - ${formatTime(widget.endTime)}",
                          style: const TextStyle(
                              fontSize: 16, color: Colors.black),
                        ),
                        const SizedBox(height: 16.0),
                        const Text(
                          "Location",
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black),
                        ),
                        Text(
                          widget.location,
                          style: const TextStyle(
                              fontSize: 16, color: Colors.black),
                        ),
                        InkWell(
                          onTap: () => _openGoogleMaps(widget.postalCode),
                          child: Row(
                            children: const [
                              Text(
                                'View Map',
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue),
                              ),
                              Icon(Icons.arrow_forward, color: Colors.blue),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16.0),
                        const Text(
                          "Tags",
                          style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black),
                        ),
                        const SizedBox(height: 8.0),
                        Wrap(
                          spacing: 8.0,
                          runSpacing: 4.0,
                          children: widget.tags.map((tag) {
                            return Chip(
                              label: Text(tag),
                              backgroundColor: Colors.grey[200],
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20.0),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(
                            height: 100.0), // Extra space before buttons
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.all(16.0),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10.0,
                    spreadRadius: 5.0,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.stretch, // Stretch buttons to full width
                children: [
                  if (!hasRSVPed && !hasVolunteered) ...[
                    ElevatedButton(
                      onPressed: () {
                        _handleUserActivity(1); // Status 1 for RSVP
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                      ),
                      child: const Text("RSVP",
                          style: TextStyle(color: Colors.white, fontSize: 25)),
                    ),
                    const SizedBox(height: 16), // Space between buttons
                    ElevatedButton(
                      onPressed: () {
                        _handleUserActivity(2); // Status 2 for Volunteer
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                          side: const BorderSide(color: Colors.black),
                        ),
                      ),
                      child: const Text("Volunteer",
                          style: TextStyle(color: Colors.black, fontSize: 25)),
                    ),
                  ] else if (hasRSVPed || hasVolunteered) ...[
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => const ViewQRPage()));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                      ),
                      child: const Text("Register Attendance",
                          style: TextStyle(color: Colors.white, fontSize: 25)),
                    ),
                    const SizedBox(height: 16), // Space between buttons
                    ElevatedButton(
                      onPressed: () {
                        _deleteUserActivity();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                      ),
                      child: const Text("Cancel Reservation",
                          style: TextStyle(color: Colors.white, fontSize: 25)),
                    ),
                  ]
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
