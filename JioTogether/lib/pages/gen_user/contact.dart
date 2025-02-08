import 'dart:async';
import 'dart:typed_data';

import 'package:built_collection/src/list.dart';
import 'package:built_value/json_object.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:grpc/grpc.dart';
import 'package:jio_together/api_client/jiotogether_backend/lib/jiotogether_backend.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/pages/gen_user/activity_details.dart';
import 'package:jio_together/pages/organisation/activity/manage_activity.dart';
import 'package:jio_together/services/activity_service.dart';
import 'package:jio_together/services/reward_service.dart';
import 'package:jio_together/services/user_service.dart';
import 'package:jio_together/utils/helper.dart';
import 'package:url_launcher/url_launcher_string.dart';

// Object to store description: keys are website, address, operating hours
class ContactDescription {
  String? website;
  String? address;
  String? operatingHours;

  ContactDescription({this.website, this.address, this.operatingHours});
}

class ContactPage extends StatefulWidget {
  final String organisationId;

  const ContactPage({super.key, required this.organisationId});

  @override
  State<ContactPage> createState() {
    return _ContactPageState();
  }
}

class _ContactPageState extends State<ContactPage> {
  bool _isLoading = true;
  ContactDescription? _contactDescription;
  String? _name;
  String? _contact;
  String? _email;
  String _currentTab = 'about';

  List<Stack> _activities = [];

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  // Format description
  ContactDescription _formatDescription(String description) {
    // Split by \n
    List<String> lines = description.split('\n');

    String? website;
    String? address;
    String? operatingHours;

    // Check each line and split by colon
    for (var line in lines) {
      List<String> parts = line.split(':');

      if (parts.length >= 2) {
        if (parts[0].toLowerCase().contains('website')) {
          // Join the rest of the parts
          website = parts.sublist(1).join(':').trim();
        } else if (parts[0].toLowerCase().contains('address')) {
          address = parts.sublist(1).join(':').trim();
        } else if (parts[0].toLowerCase().contains('operating')) {
          operatingHours = parts.sublist(1).join(':').trim();
        }
      }
    }

    ContactDescription contactDescription = ContactDescription(
      website: website,
      address: address,
      operatingHours: operatingHours,
    );
    return contactDescription;
  }

  Future<void> _fetchActivities() async {
    try {
      ActivityService activityService = ActivityService();
      UserService userService = UserService();

      final filterParam = [
        CommonBlock((b) => b
          ..key = "organiserid"
          ..operation = "eq"
          ..value = JsonObject(widget.organisationId))
      ];

      final query = ActivityQueryActivityRequest(
          (b) => b..filterParams = filterParam as ListBuilder<CommonBlock>?);

      ActivityQueryActivityResponse activities =
          await activityService.searchActivity(query);

      final activitiesList = activities.data as List<ModelsActivity>;

      List<Stack> cards = [];

      // Iterating through the activities in the list
      final userId = await getUserId();
      for (var activityData in activitiesList) {

        final filterParam = [
          CommonBlock((b) => b
            ..key = "userId"
            ..operation = "eq"
            ..value = JsonObject(userId)),
          CommonBlock((b) => b
            ..key = "activityId"
            ..operation = "eq"
            ..value = JsonObject(activityData.objectId))
        ];

        final query = ActivityQueryUserActivityRequest(
            (b) => b..filterParams = filterParam as ListBuilder<CommonBlock>?);

        final userActivityRecord =
            await activityService.searchUserActivity(query);

        final userActivityList =
            userActivityRecord.data as List<ModelsUserActivity>;

        String displayStatus = "";
        Color pillColor = Colors.grey;

        if (userActivityList.isNotEmpty) {
          displayStatus = userActivityList.first.status == 1
              ? "RSVPed"
              : userActivityList.first.status == 2
                  ? "Volunteer"
                  : "Registered";

          pillColor = userActivityList.first.status == 1
              ? const Color(0xFFBCF2BA)
              : userActivityList.first.status == 2
                  ? const Color(0xFFD9D9D9)
                  : const Color(0xFFFFA6A6);
        }

        List<int> imageBytes = [];
        List<List<int>> images = [[]];

        if ((activityData.media as List<String>).isEmpty) {
          imageBytes = await rootBundle
              .load('assets/activity_image.png')
              .then((ByteData data) => data.buffer.asUint8List());

          images = [imageBytes];
        } else {
          // final imagePaths = activityData.media;

          // // Fetch the image from the MongoDB GridFS
          // final singleResponse = await userService
          //     .getQRCode(QRFileRequest(qrfile: imagePaths.first));

          // imageBytes = singleResponse.file;

          // images = await Future.wait(
          //   imagePaths.map(
          //     (imagePath) async {
          //       final response = await userService
          //           .getQRCode(QRFileRequest(qrfile: imagePath));

          //       return response.file;
          //     },
          //   ),
          // );
        }

        cards.add(
          Stack(
            children: [
              ActivityCard(
                id: activityData.objectId!,
                name: activityData.name,
                location:
                    "${activityData.locationLine1}, ${activityData.locationLine2}",
                postalCode: activityData.locationPostal,
                noParticipant: activityData.noParticipants,
                noVolunteers: activityData.noVolunteers,
                startDate: activityData.startDate,
                endDate: activityData.endDate,
                startTime: activityData.startTime,
                endTime: activityData.endTime,
                media: imageBytes,
                onClick: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ActivityDetailsPage(
                        activity: activityData,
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
                        margin: const EdgeInsets.only(right: 18, top: 4),
                        decoration: BoxDecoration(
                          borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(8),
                              bottomRight: Radius.circular(8)),
                          color: pillColor,
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 4),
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
      // Set the state with the fetched activities and stop loading
      if (mounted) {
        setState(() {
          _activities = List<Stack>.from(cards);
        });
      }
    } catch (e) {
      print('Fetching activities failed: $e');
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  Future<void> _fetchOrganisationData() async {
    try {
      UserService userService = UserService();

      // Fetch organisation data
      ModelsUser organisation =
          await userService.findOne(userId: widget.organisationId);
          

      // Format description
      ContactDescription contactDescription =
          _formatDescription(organisation.description);

      setState(() {
        _name = organisation.firstName;
        _contact = organisation.contact.toString();
        _email = organisation.email;
        _contactDescription = contactDescription;
      });

      await _fetchActivities();
    } catch (e) {
      print('Fetching organisation failed: $e');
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

    // Fetch organisation data
    await _fetchOrganisationData();
  }

  Widget textWithIcon(String text, IconData icon, void Function()? onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12.0),
        child: RichText(
          text: TextSpan(
            children: [
              WidgetSpan(
                alignment: PlaceholderAlignment.middle,
                child: Icon(
                  icon,
                  color: Theme.of(context).colorScheme.tertiary,
                ),
              ),
              const WidgetSpan(
                child: SizedBox(width: 10),
              ),
              TextSpan(
                text: text,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      decoration:
                          onTap == null ? null : TextDecoration.underline,
                      color: Theme.of(context).colorScheme.onPrimary,
                      fontSize: 18,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(120),
        child: TopNav(
          allowBack: true,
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
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.only(bottom: 38, left: 42, right: 42),
                    child: Text(
                      _name ?? '',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onPrimary,
                          fontSize: 18),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  IntrinsicHeight(
                      child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () => setState(() {
                          _currentTab = 'about';
                        }),
                        child: Container(
                          decoration: BoxDecoration(
                            border: _currentTab == 'about'
                                ? const Border(
                                    bottom: BorderSide(
                                      color: Color(0xFFFF3F25),
                                      width: 1.5,
                                    ),
                                  )
                                : null,
                          ),
                          margin: const EdgeInsets.symmetric(horizontal: 20),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 18, vertical: 12),
                          child: Text(
                            translate("contact.about.title"),
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                    color: _currentTab == 'about'
                                        ? Theme.of(context).colorScheme.tertiary
                                        : Theme.of(context)
                                            .colorScheme
                                            .onPrimary,
                                    fontSize: 18),
                          ),
                        ),
                      ),
                      const VerticalDivider(
                        color: Color(0xFFAEAEAE),
                        endIndent: 10,
                      ),
                      GestureDetector(
                        onTap: () => setState(() {
                          _currentTab = 'events';
                        }),
                        child: Container(
                          decoration: BoxDecoration(
                            border: _currentTab == 'events'
                                ? const Border(
                                    bottom: BorderSide(
                                      color: Color(0xFFFF3F25),
                                      width: 1.5,
                                    ),
                                  )
                                : null,
                          ),
                          margin: const EdgeInsets.symmetric(horizontal: 20),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 18, vertical: 12),
                          child: Text(
                            translate("contact.events.title"),
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                    color: _currentTab == 'events'
                                        ? Theme.of(context).colorScheme.tertiary
                                        : Theme.of(context)
                                            .colorScheme
                                            .onPrimary,
                                    fontSize: 18),
                          ),
                        ),
                      ),
                    ],
                  )),
                  if (_currentTab == 'about') ...[
                    const SizedBox(height: 38),
                    Text(
                      translate("contact.about.talk"),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Theme.of(context).colorScheme.onPrimary,
                          fontWeight: FontWeight.bold,
                          fontSize: 18),
                    ),
                    const SizedBox(
                      height: 24,
                    ),
                    _contactDescription?.operatingHours == null
                        ? const SizedBox()
                        : textWithIcon(
                            _contactDescription?.operatingHours ?? '',
                            Icons.schedule,
                            null),
                    _contactDescription?.address == null
                        ? const SizedBox()
                        : textWithIcon(_contactDescription?.address ?? '',
                            Icons.home_outlined, () {
                            launchUrlString(
                              "https://www.google.com/maps/place/${_contactDescription!.address?.replaceAll(" ", "+")}",
                            );
                          }),
                    _contact == null
                        ? const SizedBox()
                        : textWithIcon(_contact ?? '', Icons.call_outlined, () {
                            launchUrlString("tel://$_contact");
                          }),
                    _contactDescription?.website == null
                        ? const SizedBox()
                        : textWithIcon(
                            _contactDescription?.website ?? '', Icons.language,
                            () {
                            launchUrlString(
                              _contactDescription?.website ?? '',
                            );
                          }),
                    _email == null
                        ? const SizedBox()
                        : textWithIcon(_email ?? '', Icons.mail_outline, () {
                            launchUrlString("mailto:$_email");
                          }),
                  ] else ...[
                    if (_activities.isEmpty) ...[
                      const Spacer(flex: 1),
                      Center(
                        child: Text(
                          translate("contact.events.noupcoming"),
                          style: Theme.of(context)
                              .textTheme
                              .bodyLarge
                              ?.copyWith(
                                  color:
                                      Theme.of(context).colorScheme.onPrimary,
                                  fontSize: 18),
                        ),
                      ),
                      const Spacer(flex: 3),
                    ] else
                      const SizedBox(height: 24),
                    Flexible(
                      child: ListView.builder(
                        itemCount: _activities.length,
                        itemBuilder: (context, index) {
                          return _activities[index];
                        },
                      ),
                    ),
                  ],
                ],
              ),
      ),
    );
  }
}
