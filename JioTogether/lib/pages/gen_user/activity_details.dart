import 'package:flutter/material.dart';
import 'dart:convert';
import 'dart:typed_data';
import 'package:grpc/grpc.dart';
import 'package:jio_together/pages/gen_user/activity_list.dart';
import 'package:jio_together/pages/gen_user/contact.dart';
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

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
    _fetchOrganiserDetails();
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
            123, // Status passed as a parameter (1 for RSVP, 0 for Volunteer)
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
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Event Image (decoded from base64)
              if (imageBytes != null)
                Padding(
                  padding: const EdgeInsets.only(top: 16.0),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12.0),
                    child: Image.memory(imageBytes,
                        fit: BoxFit.cover, height: 200, width: double.infinity),
                  ),
                ),

              const SizedBox(height: 16.0),
              // Event Title, Date, and Organizer
              Text(
                formatTitleDate(widget.startDate),
                style: const TextStyle(fontSize: 16, color: Colors.black54),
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
                      // Navigate to ContactPage
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => ContactPage(organisationId: widget.organiserId,)),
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
                  const Icon(Icons.verified, color: Colors.blue, size: 10),
                  const Spacer(),
                ],
              ),
              const SizedBox(height: 16.0),

              // About the Event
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
                style: const TextStyle(fontSize: 16, color: Colors.black),
              ),
              const SizedBox(height: 16.0),

              // Date and Time
              const Text(
                "Date and Time",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black),
              ),
              Text(
                "${formatDate(widget.startDate)}",
                style: const TextStyle(fontSize: 16, color: Colors.black),
              ),
              Text(
                "${formatTime(widget.startTime)} - ${formatTime(widget.endTime)}",
                style: const TextStyle(fontSize: 16, color: Colors.black),
              ),
              const SizedBox(height: 16.0),

              // Location section
              const Text(
                "Location",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black),
              ),
              Text(
                widget.location,
                style: const TextStyle(fontSize: 16, color: Colors.black),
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

              // Tags
              const Text(
                "Tags",
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black),
              ),
              const SizedBox(height: 8.0),

              // Display tags as chips (pill-shaped tags)
              Wrap(
                spacing: 8.0, // Space between chips
                runSpacing: 4.0, // Space between rows of chips
                children: widget.tags.map((tag) {
                  return Chip(
                    label: Text(tag),
                    backgroundColor:
                        Colors.grey[200], // Background color of the chip
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.0), // Pill-shaped
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 32.0),

              // RSVP and Volunteer Buttons
              Row(
                children: [
                  // RSVP Button
                  Expanded(
                    child: ElevatedButton(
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
                          style: TextStyle(color: Colors.white)),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        _handleUserActivity(0); // Status 0 for Volunteer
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
                          style: TextStyle(color: Colors.black)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
