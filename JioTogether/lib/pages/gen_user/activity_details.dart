import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:built_collection/src/list.dart';
import 'package:built_value/json_object.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_rating/flutter_rating.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:geolocator/geolocator.dart';
import 'package:intl/intl.dart';
import 'package:jio_together/api_client/jiotogether_backend/lib/jiotogether_backend.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/pages/gen_user/activity_list.dart';
import 'package:jio_together/pages/gen_user/contact.dart';
import 'package:jio_together/pages/gen_user/view_qr.dart';
import 'package:jio_together/services/activity_service.dart';
import 'package:jio_together/services/reward_service.dart';
import 'package:jio_together/services/user_service.dart';
import 'package:jio_together/utils/helper.dart';
import 'package:url_launcher/url_launcher.dart';

class ActivityDetailsPage extends StatefulWidget {
  final ModelsActivity activity;
  // final String id;
  // final String name;
  // final String location;
  // final String postalCode;
  // final int noParticipant;
  // final int noVolunteers;
  // final String startDate;
  // final String endDate;
  // final String startTime;
  // final String endTime;
  // final List<List<int>> media;
  // final List<String> tags;
  // final String organiserId;
  // final String description;

  const ActivityDetailsPage(
      {super.key,
    required this.activity,
    // required this.id,
    // required this.name,
    // required this.location,
    // required this.postalCode,
    // required this.noParticipant,
    // required this.noVolunteers,
    // required this.startDate,
    // required this.endDate,
    // required this.startTime,
    // required this.endTime,
    // required this.media,
    // required this.tags,
    // required this.organiserId,
  // required this.description
  ,
  });

  @override
  State<ActivityDetailsPage> createState() {
    return _ActivityDetailsPageState();
  }
}

class _ActivityDetailsPageState extends State<ActivityDetailsPage> {
  String? _organiserFirstName;
  bool hasRSVPed = false;
  bool hasVolunteered = false;
  bool hasRegistered = false;
  bool givenRating = false;

  bool isDuringActivity = false;
  bool afterActivity = false;
  bool beforeActivity = false;

  bool givingRating = false;
  bool _isLoading = true;

  bool fullyRSVPed = false;
  bool fullyVolunteered = false;

  double _rating = 5;

  Color _organiserLinkColor = Colors.blue;

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
    _checkActivityStatus();
    _fetchOrganiserDetails();
  }

  Future<void> _checkActivityStatus() async {
    try {
      DateTime now = DateTime.now();

      DateTime startDate =
          DateFormat('dd-MM-yyyy').parse(widget.activity.startDate);
      DateTime endDate =
          DateFormat('dd-MM-yyyy').parse(widget.activity.endDate);
      DateTime nowDate = DateTime(now.year, now.month, now.day);

      setState(() {
        isDuringActivity = (now.isAfter(startDate) && now.isBefore(endDate)) ||
            nowDate.isAtSameMomentAs(startDate) ||
            nowDate.isAtSameMomentAs(endDate);

        afterActivity = nowDate.isAfter(endDate);
        beforeActivity = nowDate.isBefore(startDate);
      });

      // Check if activity is full booked
      
      final activityService = ActivityService();
      final filterParam = [
        CommonBlock((b) => b
          ..key = "activityId"
          ..operation = "eq"
          ..value = JsonObject(widget.activity.objectId))
      ];

      final query = ActivityQueryUserActivityRequest(
          (b) => b..filterParams = filterParam as ListBuilder<CommonBlock>?);
      
      final response =
          await activityService.searchUserActivity(query);

      final userActivities = response.data!.toList();

      int rsvpParticipants =
          userActivities.where((activity) => activity.status == 1).length;
      int rsvpVolunteers =
          userActivities.where((activity) => activity.status == 2).length;

      setState(() {
        // No implementations for now
        fullyRSVPed = rsvpParticipants >= widget.activity.noParticipants;
        fullyVolunteered = rsvpVolunteers >= widget.activity.noVolunteers;
      });

      _checkUserActivityStatus();
    } catch (e) {
      print('Error checking activity status: $e');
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

  Future<void> _leaveRating() async {
    final activityService = ActivityService();

    try {
      final userId = await getUserId();
      final filterParam = [
        CommonBlock((b) => b
          ..key = "userId"
          ..operation = "eq"
          ..value = JsonObject(userId)),
        CommonBlock((b) => b
          ..key = "activityId"
          ..operation = "eq"
          ..value = JsonObject(widget.activity.objectId))
      ];

      final query = ActivityQueryUserActivityRequest(
          (b) => b..filterParams = filterParam as ListBuilder<CommonBlock>?);

      final userActivityRecord =
          await activityService.searchUserActivity(query);

      final updatedObject = userActivityRecord.data!.first
          .rebuild((b) => b..rating = _rating.toInt());

      final updateReq = ActivityUpdateUserActivityRequest((b) => b
        ..objectId = userActivityRecord.data!.first.objectId
        ..userActivity = updatedObject as ModelsUpdateUserActivityBuilder?);

      await activityService.updateUserActivity(updateReq);
    } catch (e) {
      print('Error updating user activity: $e');
    }

    // Also update the rewards
    final rewardService = RewardService();

    final currDate = DateFormat('dd MMM y', 'en_US').format(DateTime.now());
    final widgetName =
      jsonDecode(widget.name)['en']; // FIXME: Hardcoded language for now
    
    final remarks =
        '{"action":"Review","date":"$currDate","activity":"${widget.activity.name}"}';

    // Create a new user reward based on the user activity's inital status

    final userId = await getUserId();
    final request = RewardRedeemRewardRequest((b) => b
      ..userId = userId
      ..rewardId = ""
      ..points = "+5"
      ..status = "CLAIMED"
      ..remarks = remarks
    );
    await rewardService.redeemUserReward(request);

    setState(() {
      givingRating = false;
      givenRating = true;
    });
  }

  Future<void> _checkUserActivityStatus() async {
    try {
      String? userId = await getUserId();
      if (userId == null) return;

      // Fetch all user activities for the current activity
      final activityService = ActivityService();

      final filterParam = [
        CommonBlock((b) => b
          ..key = "userId"
          ..operation = "eq"
          ..value = JsonObject(userId)),
        CommonBlock((b) => b
          ..key = "activityId"
          ..operation = "eq"
          ..value = JsonObject(widget.activity.objectId))
      ];

      final query = ActivityQueryUserActivityRequest(
          (b) => b..filterParams = filterParam as ListBuilder<CommonBlock>?);

      final userActivities = await activityService.searchUserActivity(query);

      if (userActivities.data!.isEmpty) {
        setState(() {
          _isLoading = false;
        });
        return;
      }

      final activity = userActivities.data!.first;

      // Update UI
      setState(() {
        // Determine if the user has already RSVPed or volunteered
        activity.status == 3 || activity.status == 4
            ? hasRegistered = true
            : activity.status == 2
                ? hasVolunteered = true
                : hasRSVPed = true;

        activity.rating > 5 || activity.rating < 1
            ? givenRating = false
            : givenRating = true;

        _isLoading = false;
      });
    } catch (e) {
      print("Failed to fetch user activities: $e");
    }
  }

  Future<void> _deleteUserActivity() async {
    final activityService = ActivityService();
    try {
      String? userId = await getUserId();
      if (userId == null) return;

final filterParam = [
        CommonBlock((b) => b
          ..key = "userId"
          ..operation = "eq"
          ..value = JsonObject(userId)),
        CommonBlock((b) => b
          ..key = "activityId"
          ..operation = "eq"
          ..value = JsonObject(widget.activity.objectId))
      ];

      final query = ActivityQueryUserActivityRequest(
          (b) => b..filterParams = filterParam as ListBuilder<CommonBlock>?);

      final userActivities = await activityService.searchUserActivity(query);

      if (userActivities.data!.isEmpty) {
        return;
      }
      await activityService
          .deleteUserActivity(userActivities.data!.first.objectId!);
      // Update UI
      setState(() {});

      // Show success dialog
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(
              translate("details.dialog.cancelsuccess.title"),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
            ),
            content: Text(
              translate("details.dialog.cancelsuccess.message"),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
            ),
            actions: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Close the dialog
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ActivityListPage(),
                    ),
                    (Route<dynamic> route) => false,
                  ); // Navigate to activity list
                },
                child: Text(
                  translate("button.ok"),
                  style: const TextStyle(fontWeight: FontWeight.w500),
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
              translate("details.dialog.cancelerror.title"),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
            ),
            content: Text(
              translate("details.dialog.cancelerror.message"),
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
                child: Text(
                  translate("button.ok"),
                  style: const TextStyle(fontWeight: FontWeight.w500),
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

  // Get firstname by organisation id
  Future<void> _fetchOrganiserDetails() async {
    final userService = UserService();

    try {
      final user =
          await userService.findOne(userId: widget.activity.organiserId);
      setState(() {
        _organiserFirstName = user.firstName;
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
    if ((status == 1 && fullyRSVPed) || (status == 2 && fullyVolunteered)) {
      // Show full dialog
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(
              translate("details.dialog.fullybooked.title"),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
            ),
            content: StatefulBuilder(
                builder: (BuildContext context, StateSetter setState) {
              return RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: translate("details.dialog.fullybooked.message1",
                          args: {
                            "status": status == 1
                                ? translate("details.cta.rsvp")
                                : translate("details.cta.rsvp")
                          }),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                            fontSize: 18,
                          ),
                    ),
                    TextSpan(
                      text: translate("details.dialog.fullybooked.link"),
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: _organiserLinkColor,
                        decoration: TextDecoration.underline,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTapDown = (TapDownDetails details) {
                          setState(() {
                            _organiserLinkColor = Colors.blue[200]!;
                          });
                        }
                        ..onTapUp = (TapUpDetails details) {
                          setState(() {
                            _organiserLinkColor = Colors.blue;
                          });
                        }
                        ..onTapCancel = () {
                          setState(() {
                            _organiserLinkColor = Colors.blue;
                          });
                        }
                        ..onTap = () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ContactPage(
                                organisationId: widget.activity.organiserId,
                              ),
                            ),
                          );
                        },
                    ),
                    TextSpan(
                      text: translate("details.dialog.fullybooked.message2"),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.primary,
                            fontSize: 18,
                          ),
                    ),
                    const WidgetSpan(
                      child: SizedBox(width: 10),
                    ),
                  ],
                ),
              );
            }),
            actions: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Close the dialog
                },
                child: Text(
                  translate("button.ok"),
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
              ),
            ],
          );
        },
      );
      return;
    }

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

      final activityService = ActivityService();

      // Create a new gRPC UserActivity instance
      // Status passed as a parameter (1 for RSVP, 2 for Volunteer)
      final newUserActivity = ModelsUserActivity((b) => b
        ..userId = userId
        ..activityId = widget.activity.objectId
        ..status = status
        ..rating = 0 
      );

      // Call gRPC to create the UserActivity
      await activityService.createUserActivity(newUserActivity);

      // Show success dialog
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(
              status == 1
                  ? translate("details.dialog.rsvpsuccess.title")
                  : translate("details.dialog.volunteersuccess.title"),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onPrimary),
            ),
            content: Text(
              status == 1
                  ? translate("details.dialog.rsvpsuccess.message")
                  : translate("details.dialog.volunteersuccess.message"),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onPrimary),
            ),
            actions: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Close the dialog
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ActivityListPage(),
                    ),
                    (Route<dynamic> route) => false,
                  );
                },
                child: Text(translate("button.continue"),
                    style: const TextStyle(fontWeight: FontWeight.w500)),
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
              translate("details.dialog.actionerror.title"),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onPrimary),
            ),
            content: Text(
              translate("details.dialog.actionerror.message"),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Theme.of(context).colorScheme.onPrimary),
            ),
            actions: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(); // Close the dialog
                },
                child: Text(translate("button.ok"),
                    style: const TextStyle(fontWeight: FontWeight.w500)),
              ),
            ],
          );
        },
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    String languageCode = Localizations.localeOf(context).languageCode;
    languageCode == "ms"
        ? languageCode = "id"
        : languageCode; // fallback language

    languageCode == "ta" ? languageCode = "en" : languageCode;
    final media = widget.activity.media as List<List<int>>;
    final tags = widget.activity.tags as List<String>;

    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(120),
        child: TopNav(
          allowBack: true,
        ),
      ),
      body: RefreshIndicator(
        onRefresh: _checkActivityStatus,
        child: Container(
          width: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFFF6F5F8), Color(0xFFD6E7EB)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 0.0, vertical: 0.0),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 28.0, vertical: 0.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 16.0),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12.0),
                            child: Image.memory(
                                Uint8List.fromList(media.first),
                                fit: BoxFit.cover,
                                height: 200,
                                width: double.infinity),
                          ),
                        ),

                        const SizedBox(height: 16.0),
                        Text(
                          formatTitleDate(widget.activity.startDate),
                          style: const TextStyle(
                              fontSize: 16, color: Colors.black54),
                        ),
                        Text(
                          jsonDecode(widget.activity.name)[languageCode],
                          style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.redAccent),
                        ),
                        SizedBox(
                          width: double.infinity,
                          child: InkWell(
                            onTapDown: (TapDownDetails details) {
                              setState(
                                () {
                                  _organiserLinkColor = Colors.blue[200]!;
                                },
                              );
                            },
                            onTapUp: (TapUpDetails details) {
                              setState(
                                () {
                                  _organiserLinkColor = Colors.blue;
                                },
                              );
                            },
                            onTapCancel: () {
                              setState(() {
                                _organiserLinkColor = Colors.blue;
                              });
                            },
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => ContactPage(
                                          organisationId:
                                              widget.activity.organiserId,
                                        )),
                              );
                            },
                            child: Wrap(
                              direction: Axis.horizontal,
                              children: [
                                RichText(
                                  text: TextSpan(
                                    children: <InlineSpan>[
                                      TextSpan(
                                        text: '${translate("details.by")} ',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Theme.of(context)
                                              .colorScheme
                                              .primary,
                                        ),
                                      ),
                                      TextSpan(
                                        text: _organiserFirstName,
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: _organiserLinkColor,
                                          decoration: TextDecoration.underline,
                                        ),
                                      ),
                                      const WidgetSpan(
                                          child: SizedBox(width: 6)),
                                      const WidgetSpan(
                                        alignment: PlaceholderAlignment.middle,
                                        child: Icon(Icons.verified,
                                            color: Colors.blue, size: 22),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 16.0),
                        Text(
                          translate("details.about"),
                          style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          jsonDecode(widget.activity.description)[languageCode],
                          style: const TextStyle(
                              fontSize: 16, color: Colors.black),
                        ),
                        const SizedBox(height: 16.0),
                        Text(
                          translate("details.date"),
                          style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black),
                        ),
                        Text(
                          formatDate(widget.activity.startDate),
                          style: const TextStyle(
                              fontSize: 16, color: Colors.black),
                        ),
                        Text(
                          "${formatTime(widget.activity.startTime)} - ${formatTime(widget.activity.endTime)}",
                          style: const TextStyle(
                              fontSize: 16, color: Colors.black),
                        ),
                        const SizedBox(height: 16.0),
                        Text(
                          translate("details.location"),
                          style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black),
                        ),
                        Text(
                          "${widget.activity.locationLine1}, ${widget.activity.locationLine2}",
                          style: const TextStyle(
                              fontSize: 16, color: Colors.black),
                        ),
                        InkWell(
                          onTap: () =>
                              _openGoogleMaps(widget.activity.locationPostal),
                          child: Row(
                            children: [
                              Text(
                                translate("details.map"),
                                style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.blue),
                              ),
                              const Icon(Icons.arrow_forward,
                                  color: Colors.blue),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16.0),
                        Text(
                          translate("details.tags"),
                          style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black),
                        ),
                        const SizedBox(height: 8.0),
                        Wrap(
                          spacing: 8.0,
                          runSpacing: 4.0,
                          children: tags.map((tag) {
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
                          height: 50.0,
                        ), // Extra space before buttons
                      ],
                    ),
                  ),
                ),
              ),

              // CTA Buttons
              Container(
                padding: const EdgeInsets.all(16.0),
                decoration: const BoxDecoration(
                  color: Color(0xFFEBEBEB),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10.0,
                      spreadRadius: 5.0,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment
                      .stretch, // Stretch buttons to full width
                  children: [
                    // CTA here

                    if (_isLoading) ...[
                      const SizedBox(
                        height: 60,
                        child: Center(
                          child: CircularProgressIndicator(),
                        ),
                      )
                    ] else if (hasRSVPed || hasVolunteered) ...[
                      if (beforeActivity || isDuringActivity) ...[
                        // User has RSVPed, allow to cancel
                        // RSVPed or stated volunteer
                        SizedBox(
                          width: double.infinity,
                          height: 60.0,
                          child: ElevatedButton(
                            onPressed: isDuringActivity
                                ? () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const ViewQRPage(),
                                      ),
                                    );
                                  }
                                : null,
                            style: ElevatedButton.styleFrom(
                              elevation: 5,
                              backgroundColor:
                                  Theme.of(context).colorScheme.primary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: isDuringActivity
                                ? Text(
                                    translate("details.cta.registerattendance"),
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: Colors.white,
                                        ),
                                  )
                                : Text(
                                    translate("details.cta.notstarted"),
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                          color: Colors.white,
                                        ),
                                  ),
                          ),
                        ),
                        const SizedBox(height: 16), // Space between buttons
                        SizedBox(
                          width: double.infinity,
                          height: 60.0,
                          child: ElevatedButton(
                            onPressed: () {
                              _deleteUserActivity();
                            },
                            style: ElevatedButton.styleFrom(
                              elevation: 5,
                              backgroundColor:
                                  Theme.of(context).colorScheme.tertiary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              translate("details.cta.cancel"),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: Colors.white,
                                  ),
                            ),
                          ),
                        ),
                      ] else if (afterActivity) ...[
                        // Show that activity has ended
                        SizedBox(
                          width: double.infinity,
                          height: 60.0,
                          child: Center(
                            child: Text(
                              translate("details.cta.ended"),
                              style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black),
                            ),
                          ),
                        )
                      ]
                    ] else if (!hasRSVPed &&
                        !hasVolunteered &&
                        !hasRegistered) ...[
                      if (beforeActivity || isDuringActivity) ...[
                        // New activity
                        SizedBox(
                          width: double.infinity,
                          height: 60.0,
                          child: ElevatedButton(
                            onPressed: () {
                              _handleUserActivity(1);
                            },
                            style: ElevatedButton.styleFrom(
                              elevation: 5,
                              backgroundColor: fullyRSVPed
                                  ? const Color(0xFFAEAEAE)
                                  : Theme.of(context).colorScheme.primary,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              translate("details.cta.rsvp"),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: Colors.white,
                                  ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16), // Space between buttons
                        SizedBox(
                          width: double.infinity,
                          height: 60.0,
                          child: ElevatedButton(
                            onPressed: () {
                              _handleUserActivity(2);
                            },
                            style: ElevatedButton.styleFrom(
                              elevation: 8,
                              backgroundColor: fullyVolunteered
                                  ? const Color(0xFFAEAEAE)
                                  : Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              translate("details.cta.volunteer"),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: fullyVolunteered
                                        ? Colors.white
                                        : Theme.of(context).colorScheme.primary,
                                  ),
                            ),
                          ),
                        ),
                      ] else if (afterActivity) ...[
                        // Show that activity has ended
                        SizedBox(
                          width: double.infinity,
                          height: 60.0,
                          child: Center(
                            child: Text(
                              translate("details.cta.ended"),
                              style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black),
                            ),
                          ),
                        )
                      ]
                    ] else if (givenRating) ...[
                      // Show Thank you message
                      SizedBox(
                        width: double.infinity,
                        height: 60.0,
                        child: Center(
                          child: Text(
                            translate("details.cta.thankyou"),
                            style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Colors.black),
                          ),
                        ),
                      )
                    ] else if (givingRating) ...[
                      // User click on Leave Rating, Show rating form
                      StarRating(
                        color: Theme.of(context).colorScheme.tertiary,
                        size: 42,
                        rating: _rating,
                        allowHalfRating: false,
                        onRatingChanged: (newRating) =>
                            setState(() => _rating = newRating),
                      ),
                      const SizedBox(height: 16), // Space between buttons
                      SizedBox(
                        width: double.infinity,
                        height: 60.0,
                        child: ElevatedButton(
                          onPressed: _leaveRating,
                          style: ElevatedButton.styleFrom(
                            elevation: 5,
                            backgroundColor:
                                Theme.of(context).colorScheme.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            translate("details.cta.submitrating"),
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: Colors.white,
                                ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        height: 60.0,
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() {
                              givingRating = false;
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            elevation: 5,
                            backgroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            translate("button.cancel"),
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                          ),
                        ),
                      ),
                    ] else if (hasRegistered) ...[
                      // Allow  to leave rating
                      SizedBox(
                        width: double.infinity,
                        height: 60.0,
                        child: ElevatedButton(
                          onPressed: null,
                          style: ElevatedButton.styleFrom(
                            elevation: 5,
                            backgroundColor:
                                Theme.of(context).colorScheme.primary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            translate("details.cta.registered"),
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: Colors.white,
                                ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 16), // Space between buttons
                      SizedBox(
                        width: double.infinity,
                        height: 60.0,
                        child: ElevatedButton(
                          onPressed: () {
                            setState(() {
                              givingRating = true;
                            });
                          },
                          style: ElevatedButton.styleFrom(
                            elevation: 5,
                            backgroundColor:
                                Theme.of(context).colorScheme.tertiary,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            translate("details.cta.rating"),
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: Colors.white,
                                ),
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 32),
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
