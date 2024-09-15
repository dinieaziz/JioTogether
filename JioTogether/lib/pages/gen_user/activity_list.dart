import 'dart:io';
import 'package:flutter/services.dart';
import 'package:grpc/grpc.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/pages/gen_user/activity_details.dart';
import 'package:jio_together/services/activity_service.dart';
import 'package:jio_together/services/grpc/activity/activity.pb.dart';
import 'package:jio_together/services/grpc/user/user.pb.dart';
import 'package:jio_together/services/user_service.dart';
import 'package:jio_together/utils/helper.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:intl/intl.dart';
import 'dart:convert';
import 'dart:typed_data';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

// Your API key should be stored securely, not hardcoded like this.
const String googleAPIKey = 'AIzaSyBesfCKLgTgKIZTPVmJQwalsMi_DlO0V7c';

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
  final List<String> tags;
  final String organiserid;

  Activity(
      {required this.id,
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
      required this.tags,
      required this.organiserid});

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
        tags: data['tags'] != null ? List<String>.from(data['tags']) : [],
        organiserid: data['organiserId']);
  }
}

class LatLng {
  final double lat;
  final double lng;

  LatLng(this.lat, this.lng);
}

// Geocode postal code to get coordinates
Future<LatLng> getCoordinatesFromPostalCode(String postalCode) async {
  final response = await http.get(
    Uri.parse(
        'https://maps.googleapis.com/maps/api/geocode/json?address=$postalCode=country:SG&key=$googleAPIKey'),
  );

  if (response.statusCode == 200) {
    var data = json.decode(response.body);
    if (data['results'] != null && data['results'].isNotEmpty) {
      var location = data['results'][0]['geometry']['location'];
      return LatLng(location['lat'], location['lng']);
    } else {
      throw Exception('No location data found for postal code: $postalCode');
    }
  } else {
    throw Exception('Failed to load coordinates');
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
  final List<String> tags;
  final double distance;
  final String organiserId;
  final String description;
  final void Function(
      String id,
      String name,
      String location,
      String postalCode,
      int noParticipant,
      int noVolunteers,
      String startDate,
      String endDate,
      String startTime,
      String endTime,
      List<String> media,
      List<String> tags,
      String organiserId,
      String description) onClick;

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
      this.tags = const [],
      required this.distance,
      required this.onClick,
      required this.organiserId,
      required this.description});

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
        onTap: () => onClick(
            id,
            name,
            location,
            postalCode,
            noParticipant,
            noVolunteers,
            startDate,
            endDate,
            startTime,
            endTime,
            media,
            tags,
            organiserId,
            description),
        child: Card(
          color: const Color(0xFFFFFEFD),
          child: Container(
            width: double.infinity,
            padding:
                const EdgeInsets.symmetric(horizontal: 14.0, vertical: 18.0),
            child: Row(
              children: [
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
                        location,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: const Color(0xFF0C1619),
                              fontWeight: FontWeight.w500,
                              fontSize: 14,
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
                      const SizedBox(height: 8),
                      Text(
                        '${distance.toStringAsFixed(2)} km away',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Colors.grey,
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
  List<ActivityCard> _cards = [];
  bool _locationServiceEnabled = false;

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
    _checkLocationPermission();
  }

  Future<void> _checkLocationPermission() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    bool permissionGranted = await _requestLocationPermission();

    setState(() {
      _locationServiceEnabled = serviceEnabled && permissionGranted;
    });
  }

  Future<bool> _requestLocationPermission() async {
    final permission = await Geolocator.requestPermission();
    return permission == LocationPermission.always ||
        permission == LocationPermission.whileInUse;
  }

  Future<Position> _getCurrentLocation() async {
    return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high);
  }

  Future<ProtoUser?> _fetchUserData(userId) async {
    // Get user data
    try {
      print('Fetching user data');
      ClientChannel channel = await createUserChannel();

      ProtoUser user = await UserService(channel).findOneUser(id: userId);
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
    List<ActivityCard> cards = [];

    try {
      print('Fetching activities');

      ClientChannel channel = await createActivityChannel();
      ActivityService activityService = ActivityService(channel);
      Activities allActivities = await activityService.findAllActivities();

      final activitiesList = allActivities.activities;

      Position currentPosition = await _getCurrentLocation();
      print(currentPosition);
      // Iterating through the activities in the list
      for (var activityData in activitiesList) {
        print('Data fetched from MongoDB: $activityData');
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
            media: activityData.media ?? [],
            tags: activityData.tags ?? [],
            organiserid: activityData.organiserid);

        // Get the coordinates of the activity based on postal code
        LatLng activityCoordinates =
            await getCoordinatesFromPostalCode(activity.locationPostal);

        // Calculate the distance between the user and the activity location
        double distanceInMeters = Geolocator.distanceBetween(
          currentPosition.latitude,
          currentPosition.longitude,
          activityCoordinates.lat,
          activityCoordinates.lng,
        );
        double distanceInKm = distanceInMeters / 1000;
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
            media: activity.media,
            tags: activity.tags,
            distance: distanceInKm,
            organiserId: activity.organiserid,
            description: activity.description,
            onClick: (id,
                name,
                location,
                postalCode,
                noParticipant,
                noVolunteers,
                startDate,
                endDate,
                startTime,
                endTime,
                media,
                tags,
                organiserid,
                description) {
              print('Activity clicked:');
              print('ID: $id');
              print('Name: $name');
              print('Location: $location');
              print('Postal Code: $postalCode');
              print('Number of Participants: $noParticipant');
              print('Number of Volunteers: $noVolunteers');
              print('Start Date: $startDate');
              print('End Date: $endDate');
              print('Start Time: $startTime');
              print('End Time: $endTime');
              print('Media: $media');
              print('Tags from list page: $tags');
              print('Organiser ID: $organiserid');
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ActivityDetailsPage(
                      id: id,
                      name: name,
                      location: location,
                      postalCode: postalCode,
                      noParticipant: noParticipant,
                      noVolunteers: noVolunteers,
                      startDate: startDate,
                      endDate: endDate,
                      startTime: startTime,
                      endTime: endTime,
                      media: media,
                      tags: tags,
                      organiserId: organiserid,
                      description: description),
                ),
              );
            },
          ),
        );
      }
      // Sort the activities by distance
      cards.sort((a, b) => a.distance.compareTo(b.distance));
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
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    } else {
      for (int i = activities.activities.length - 1; i >= 0; i--) {
        ProtoActivity activity = activities.activities[i];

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
      if (mounted) {
        setState(() {
          _isLoading = false;
          _cards = cards;
        });
      }
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(120),
        child: TopNav(
          action: "Logout",
          secondaryAction: "My Rewards",
        ),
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
                ? Expanded(
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const CircularProgressIndicator(),
                          const SizedBox(height: 16),
                          Text(
                            "Finding nearest activities near you",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: Colors.grey,
                                  fontSize: 16,
                                ),
                          ),
                        ],
                      ),
                    ),
                  )
                : Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: _cards,
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
