import 'package:flutter/material.dart';
import 'dart:convert';
import 'dart:typed_data';
import 'package:grpc/grpc.dart';
import 'package:jio_together/pages/gen_user/activity_list.dart';
import 'package:jio_together/services/user_service.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/utils/check_login.dart';
import 'package:jio_together/services/activity_service.dart';
import 'package:jio_together/services/grpc/activity/activity.pb.dart';
import 'dart:async';
import 'package:intl/intl.dart';
import 'package:jio_together/services/grpc/protobuf/timestamp.pb.dart';

// Method to decode base64 string to bytes
Uint8List? decodeBase64(String base64String) {
  try {
    return base64.decode(base64String);
  } catch (e) {
    print('Error decoding base64: $e');
    return null;
  }
}

// class UserActivity {
//   final String userId;
//   final String activityId;
//   final Timestamp dateTime;
//   final int status;
//   final int rating;

//   UserActivity({
//     required this.userId,
//     required this.activityId,
//     required this.dateTime,
//     required this.status,
//     required this.rating,
//   });
// }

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
  final double distance;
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
      required this.distance,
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

  //get firstname by organisation id
  Future<void> _fetchOrganiserDetails() async {
    ClientChannel channel = await createChannel();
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

      // Optionally show a confirmation message
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: Text(status == 1
                ? 'RSVP successful!'
                : 'Volunteer registration successful!')),
      );
    } catch (e) {
      print('Error creating UserActivity: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to complete the action')),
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
                            builder: (context) => ActivityListPage()),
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
