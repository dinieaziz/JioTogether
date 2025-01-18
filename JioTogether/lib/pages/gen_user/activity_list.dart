import 'package:flutter/services.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:grpc/grpc.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/pages/gen_user/activity_details.dart';
import 'package:jio_together/pages/gen_user/contact.dart';
import 'package:jio_together/pages/gen_user/points.dart';
import 'package:jio_together/pages/gen_user/view_qr.dart';
import 'package:jio_together/services/activity_service.dart';
import 'package:jio_together/services/grpc/activity/activity.pb.dart';
import 'package:jio_together/services/grpc/user/user.pb.dart';
import 'package:jio_together/services/user_service.dart';
import 'package:jio_together/utils/helper.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:intl/intl.dart';
import 'dart:convert';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

const String googleAPIKey = 'AIzaSyBxE260z-WQwEpaF0DyA8H-CQtAMES0_j4';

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
    required this.tags,
    required this.organiserid,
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
Future<LatLng> getCoordinatesFromPostalCode(
    String postalCode, bool useMockData) async {
  if (useMockData) {
    return LatLng(1.3521, 103.8198);
  }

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
  final List<int> media;
  final List<String> tags;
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
      List<int> media,
      List<String> tags,
      String organiserId,
      String description) onClick;
  final double? distance;

  const ActivityCard({
    super.key,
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
    this.media = const [],
    this.tags = const [],
    required this.onClick,
    required this.organiserId,
    required this.description,
    this.distance,
  });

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

  @override
  Widget build(BuildContext context) {
    Uint8List? imageBytes;
    imageBytes = Uint8List.fromList(media);

    String languageCode = Localizations.localeOf(context).languageCode;
    languageCode == "ms"
        ? languageCode = "id"
        : languageCode; // fallback language

    languageCode == "ta" ? languageCode = "en" : languageCode;

    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      color: const Color(0xFFFFFEFD),
      child: InkWell(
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
          description,
        ),
        splashColor: const Color(0xFFAEAEAE),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 18.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.memory(
                    imageBytes,
                    height: 100,
                    width: 100,
                    fit: BoxFit.cover,
                  )),
              const SizedBox(width: 20),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      jsonDecode(name)[languageCode],
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: const Color(0xFFFF3F25),
                            fontWeight: FontWeight.w500,
                          ),
                    ),
                    const SizedBox(height: 2),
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
                    const SizedBox(height: 2),
                    Text(
                      '${formatDate(startDate)}\n${formatTime(startTime)} - ${formatTime(endTime)}',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: const Color(0xFF0C1619),
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                    ),
                    const SizedBox(height: 2),
                    distance?.isNaN ?? true
                        ? const SizedBox()
                        : Text(
                            translate("home.distance", args: {
                              "distance": distance?.toStringAsFixed(2)
                            }),
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: Colors.grey,
                                    ),
                          ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CentreCard extends StatelessWidget {
  final String name;
  final String address;
  final String id;
  final String distance;

  const CentreCard(this.name, this.address, this.id, this.distance,
      {super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      color: const Color(0xFFFFFEFD),
      child: InkWell(
        onTap: () => {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ContactPage(
                organisationId: id,
              ),
            ),
          )
        },
        splashColor: const Color(0xFFAEAEAE),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 18.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(width: 20),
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
                    const SizedBox(height: 2),
                    Text(
                      address,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: const Color(0xFF0C1619),
                            fontWeight: FontWeight.w500,
                            fontSize: 14,
                          ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '$distance km',
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: Colors.grey,
                          ),
                    ),
                    const SizedBox(height: 2),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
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

  String _currentTab = 'activities';
  String _points = "0";
  bool _isActivityLoading = true;
  bool _isCentreLoading = true;

  List<Stack> _cards = [];
  List<CentreCard> _centres = [];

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
      ClientChannel channel = await createUserChannel();

      ProtoUser user = await UserService(channel).findOneUser(id: userId);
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
    if (mounted) {
      setState(() {
        _isActivityLoading = true;
      });
    }
    List<Stack> cards = [];

    try {
      userId = await getUserId();
      ClientChannel channel = await createActivityChannel();
      ActivityService activityService = ActivityService(channel);

      ClientChannel userChannel = await createUserChannel();
      UserService userService = UserService(userChannel);

      Activities allActivities = await activityService.findAllActivities();

      final activitiesList = allActivities.activities;
      print('Activities fetched: ${activitiesList.length}');

      Position currentPosition = await _getCurrentLocation();
      // Iterating through the activities in the list
      for (var activityData in activitiesList) {
        if (activityData.startdate.isEmpty) {
          // If activity has no start date, skip it
          // This case only occurs when the activity is from v2 because we are sharing the same mongoDB
          // For now, we use this to filter out the activities from v2
          // And v1 and v2 schemas are different
          // To deprecate and remove this check in the future
          continue;
        }

        // If activity has passed, skip it
        if (DateFormat('dd-MM-yyyy').parse(activityData.enddate).isBefore(
              DateTime.now().add(
                const Duration(days: -3),
              ),
            )) {
          continue;
        }

        final userActivity = await activityService.findAllUserActivities(
            activityid: activityData.id, userid: userId);

        String displayStatus = "";
        Color pillColor = Colors.grey;

        if (userActivity.useractivities.isNotEmpty) {
          displayStatus = userActivity.useractivities.first.status == 1
              ? translate("home.activitystatus.rsvp")
              : userActivity.useractivities.first.status == 2
                  ? translate("home.activitystatus.volunteer")
                  : translate("home.activitystatus.registered");

          pillColor = userActivity.useractivities.first.status == 1
              ? const Color(0xFFBCF2BA)
              : userActivity.useractivities.first.status == 2
                  ? const Color(0xFFD9D9D9)
                  : const Color(0xFFFFA6A6);
        }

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
          media: activityData.media.isEmpty ? [] : activityData.media,
          tags: activityData.tags,
          organiserid: activityData.organiserid,
        );

        // Get the coordinates of the activity based on postal code
        LatLng activityCoordinates =
            await getCoordinatesFromPostalCode(activity.locationPostal, true);

        // Calculate the distance between the user and the activity location
        double distanceInMeters = Geolocator.distanceBetween(
          currentPosition.latitude,
          currentPosition.longitude,
          activityCoordinates.lat,
          activityCoordinates.lng,
        );
        double distanceInKm = distanceInMeters / 1000;

        List<int> imageBytes = [];
        List<List<int>> images = [[]];

        if (activityData.media.isEmpty) {
          imageBytes = await rootBundle
              .load('assets/activity_image.png')
              .then((ByteData data) => data.buffer.asUint8List());

          images = [imageBytes];
        } else {
          final imagePaths = activityData.media;

          // Fetch the image from the MongoDB GridFS
          final singleResponse = await userService
              .getQRCode(QRFileRequest(qrfile: imagePaths.first));

          imageBytes = singleResponse.file;

          images = await Future.wait(
            imagePaths.map(
              (imagePath) async {
                final response = await userService
                    .getQRCode(QRFileRequest(qrfile: imagePath));

                return response.file;
              },
            ),
          );
        }

        // Create ActivityCard widgets using the fetched data
        cards.add(
          Stack(
            children: [
              ActivityCard(
                id: activity.id,
                name: activity.name,
                location:
                    "${activity.locationLine1}, ${activity.locationLine2}",
                postalCode: activity.locationPostal,
                noParticipant: activity.noParticipant,
                noVolunteers: activity.noVolunteers,
                startDate: activity.startDate,
                endDate: activity.endDate,
                startTime: activity.startTime,
                endTime: activity.endTime,
                media: imageBytes,
                tags: activity.tags,
                distance: distanceInKm,
                organiserId: activity.organiserid,
                description: activity.description,
                onClick: (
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
                  organiserid,
                  description,
                ) {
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
                        media: images,
                        tags: tags,
                        organiserId: organiserid,
                        description: description,
                      ),
                    ),
                  );
                },
              ),
              displayStatus.isEmpty
                  ? const SizedBox()
                  : Align(
                      alignment: Alignment.topRight,
                      child: Container(
                        margin: const EdgeInsets.only(right: 18),
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(8),
                              bottomRight: Radius.circular(8)),
                          color: pillColor,
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 3),
                        child: Text(
                          translate(displayStatus),
                          style: Theme.of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(
                                  fontSize: 12,
                                  color:
                                      Theme.of(context).colorScheme.onPrimary),
                        ),
                      ),
                    ),
            ],
          ),
        );
      }

      // Sort the activities by distance
      cards.sort((a, b) {
        ActivityCard activityCardA = a.children.first as ActivityCard;
        ActivityCard activityCardB = b.children.first as ActivityCard;

        // Compare the distance property
        return activityCardA.distance!.compareTo(activityCardB.distance!);
      });
      // Set the state with the fetched activities and stop loading
      if (mounted) {
        setState(() {
          _cards = List<Stack>.from(cards);
        });
      }
    } catch (error) {
      print("Error fetching activities: $error");

      if (mounted) {
        setState(() {});
      }
    }
    return null;
  }

  Future<void> _fetchCentres() async {
    // Fetch centres
    final String data =
        await rootBundle.loadString('assets/active_ageing_centres.json');
    final List<dynamic> centres = jsonDecode(data);

    List<CentreCard> cards = [];
    List<Future<void>> futures = [];

    try {
      // Get the user's current location
      Position currentPosition = await _getCurrentLocation();

      for (var centre in centres) {
        String address = centre["address"]!;
        String postalCode = address.substring(address.length - 6);

        if (futures.length == 15) {
          await Future.wait(futures);
          futures.clear();
        }

        // Coordinates for the centre based on the postal code

        futures.add(getCoordinatesFromPostalCode(postalCode, true)
            .then((LatLng centreCoordinates) {
          // Calculate the distance
          double distanceInMeters = Geolocator.distanceBetween(
            currentPosition.latitude,
            currentPosition.longitude,
            centreCoordinates.lat,
            centreCoordinates.lng,
          );
          double distanceInKm = distanceInMeters / 1000;

          // Add to the list of CentreCards
          cards.add(
            CentreCard(
              centre["name"]!,
              centre["address"]!,
              centre['id'],
              distanceInKm.toStringAsFixed(2),
            ),
          );
        }));
      }

      // Sort the centres by distance
      cards.sort((a, b) {
        return double.parse(a.distance).compareTo(double.parse(b.distance));
      });

      // Set the state with the fetched and sorted centres
      if (mounted) {
        setState(() {
          _centres = List<CentreCard>.from(cards);
        });
      }
    } catch (error) {
      print("Error fetching centres: $error");

      if (mounted) {
        setState(() {});
      }
    }
  }

  Future<void> _checkLoginStatus() async {
    userId = await getUserId();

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

    // Update points
    setState(() {
      _points = currUser!.points.toString();
    });

    _fetchActivities().then((_) {
      setState(() {
        _isActivityLoading = false;
      });
    });

    _fetchCentres().then((_) {
      setState(() {
        _isCentreLoading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(120),
        child: TopNav(
          action: "Profile",
          secondaryAction: "Rewards",
        ),
      ),
      body: RefreshIndicator(
        edgeOffset: 158.0,
        onRefresh: _checkLoginStatus,
        child: Container(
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
                "${translate("home.title")}$_name",
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      color: Theme.of(context).colorScheme.onPrimary,
                      fontSize: 32,
                    ),
              ),
              const SizedBox(height: 10),
              Container(
                margin: const EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.0),
                  color: const Color(0xFFFFFEFD),
                ),
                child: IntrinsicHeight(
                  child: Row(
                    children: [
                      Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(20.0),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) {
                                  return const ViewQRPage();
                                },
                              ),
                            );
                          },
                          splashColor: const Color(0xFFAEAEAE),
                          child: Container(
                            width: MediaQuery.of(context).size.width * 0.4,
                            padding: const EdgeInsets.symmetric(vertical: 24),
                            child: Column(
                              children: [
                                Icon(Icons.qr_code,
                                    size: 38,
                                    color:
                                        Theme.of(context).colorScheme.tertiary),
                                Text(
                                  translate("home.qr"),
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .tertiary,
                                        fontSize: 16,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      const VerticalDivider(
                        color: Color(0xFFAEAEAE),
                        endIndent: 32,
                        indent: 32,
                        thickness: 2,
                      ),
                      Material(
                        color: Colors.transparent,
                        child: InkWell(
                          borderRadius: BorderRadius.circular(20.0),
                          onTap: () {
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) {
                                  return const PointsPage();
                                },
                              ),
                            );
                          },
                          splashColor: const Color(0xFFAEAEAE),
                          child: Container(
                            width: MediaQuery.of(context).size.width * 0.4,
                            padding: const EdgeInsets.symmetric(vertical: 24),
                            child: Column(
                              children: [
                                Text(
                                  _points,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .tertiary,
                                      ),
                                ),
                                Text(
                                  translate("home.points"),
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .tertiary,
                                        fontSize: 16,
                                      ),
                                )
                              ],
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              IntrinsicHeight(
                  child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(),
                  GestureDetector(
                    onTap: () => setState(() {
                      _currentTab = 'activities';
                    }),
                    child: Container(
                      width: (MediaQuery.of(context).size.width - 28) * 0.38,
                      decoration: BoxDecoration(
                        border: _currentTab == 'activities'
                            ? const Border(
                                bottom: BorderSide(
                                  color: Color(0xFFFF3F25),
                                  width: 1.5,
                                ),
                              )
                            : null,
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Text(
                        textAlign: TextAlign.center,
                        translate("home.tabs.activities"),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: _currentTab == 'activities'
                                ? Theme.of(context).colorScheme.tertiary
                                : Theme.of(context).colorScheme.onPrimary,
                            fontSize: 18),
                      ),
                    ),
                  ),
                  const Spacer(),
                  const VerticalDivider(
                    color: Color(0xFFAEAEAE),
                    endIndent: 10,
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () => setState(() {
                      _currentTab = 'centres';
                    }),
                    child: Container(
                      width: (MediaQuery.of(context).size.width - 28) * 0.38,
                      decoration: BoxDecoration(
                        border: _currentTab == 'centres'
                            ? const Border(
                                bottom: BorderSide(
                                  color: Color(0xFFFF3F25),
                                  width: 1.5,
                                ),
                              )
                            : null,
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Text(
                        textAlign: TextAlign.center,
                        translate("home.tabs.centres"),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: _currentTab == 'centres'
                                ? Theme.of(context).colorScheme.tertiary
                                : Theme.of(context).colorScheme.onPrimary,
                            fontSize: 18),
                      ),
                    ),
                  ),
                  const Spacer(),
                ],
              )),
              const SizedBox(height: 16),
              _currentTab == 'activities'
                  ? _isActivityLoading
                      ? Expanded(
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const CircularProgressIndicator(),
                                const SizedBox(height: 16),
                                Text(
                                  translate("home.finding"),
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
                              children: [
                                ..._cards,
                                const SizedBox(height: 50),
                              ],
                            ),
                          ),
                        )
                  : _isCentreLoading
                      ? Expanded(
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const CircularProgressIndicator(),
                                const SizedBox(height: 16),
                                Text(
                                  translate("home.finding"),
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
                              children: [
                                ..._centres,
                                const SizedBox(height: 50),
                              ],
                            ),
                          ),
                        ),
            ],
          ),
        ),
      ),
    );
  }
}
