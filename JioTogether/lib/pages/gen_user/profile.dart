import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:grpc/grpc.dart';
import 'package:intl/intl.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/pages/gen_user/activity_details.dart';
import 'package:jio_together/pages/gen_user/activity_list.dart';
import 'package:jio_together/pages/gen_user/view_qr.dart';
import 'package:jio_together/services/activity_service.dart';
import 'package:jio_together/services/grpc/activity/activity.pb.dart';
import 'package:jio_together/services/grpc/reward/index.dart';
import 'package:jio_together/services/grpc/user/user.pb.dart';
import 'package:jio_together/services/reward_service.dart';
import 'package:jio_together/services/user_service.dart';
import 'package:jio_together/utils/helper.dart';

class UserRewardCard extends StatelessWidget {
  final String name;
  final String status;
  final String dateTime;

  const UserRewardCard({
    super.key,
    required this.name,
    required this.status,
    required this.dateTime,
  });

  @override
  Widget build(BuildContext context) {
    Color pillColor = status == "CLAIMED"
        ? const Color(0xFFBCF2BA)
        : status == "PENDING"
            ? const Color(0xFFD9D9D9)
            : const Color(0xFFFFA6A6);

    Color expiredTextColor = const Color(0xFFAEAEAE);
    bool isExpired = status == "EXPIRED";

    String formattedStatus =
        translate("rewards.myrewards.status.${status.toLowerCase()}");

    return Card(
      color: status == "EXPIRED"
          ? const Color(0xFFEBEBEB)
          : const Color(0xFFFFFEFD),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 18.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              name,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: isExpired
                        ? expiredTextColor
                        : Theme.of(context).colorScheme.tertiary,
                    fontWeight: FontWeight.w500,
                  ),
            ),
            const SizedBox(height: 2),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: pillColor,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              child: Text(
                formattedStatus,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    fontSize: 12,
                    color: Theme.of(context).colorScheme.onPrimary),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              status == "EXPIRED"
                  ? "${translate('rewards.myrewards.expires')} $dateTime"
                  : "${translate('rewards.myrewards.expired')} $dateTime",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: isExpired
                      ? expiredTextColor
                      : Theme.of(context).colorScheme.onPrimary,
                  fontSize: 16),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() {
    return _ProfilePageState();
  }
}

class _ProfilePageState extends State<ProfilePage> {
  bool _isLoading = true;
  String? _name;

  List<UserRewardCard> _userRewardCards = [];
  List<UserRewardCard> _userRewardCardsDisplay = [];
  List<Stack> _userActivityCards = [];
  List<Stack> _userActivityCardsDisplay = [];

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _getUserRewards(
      RewardService rewardService, String userId) async {
    try {
      // Make the gRPC call to find all rewards
      UserRewards userReward = await rewardService
          .getUserRewards(UserRewardsRequest(userid: userId));

      List<UserRewardCard> userRewardsCards = [];

      // Create a cache for rewards
      Map<String, ProtoReward> rewardIdCache = {};

      for (int i = userReward.rewards.length - 1; i >= 0; i--) {
        // We have the rewards id, now we need to get the reward name

        // Get the reward details
        late ProtoReward rewardDetails;

        //Check if the reward is in the cache
        if (userReward.rewards[i].rewardid != "") {
          // Vouchers
          if (!rewardIdCache.containsKey(userReward.rewards[i].rewardid)) {
            rewardDetails = await rewardService
                .findOneReward(userReward.rewards[i].rewardid);
            rewardIdCache[userReward.rewards[i].rewardid] = rewardDetails;
          } else {
            rewardDetails = rewardIdCache[userReward.rewards[i].rewardid]!;
          }

          // Parse the date string to a DateTime object
          DateTime dateTime = DateTime.parse(userReward.rewards[i].datetime);

          DateTime expiryDate = DateTime(
            dateTime.year,
            dateTime.month + 6,
            dateTime.day,
          );

          // Format the date to the desired format
          DateFormat formatter = DateFormat('dd MMM yyyy');
          String formattedDate = formatter.format(expiryDate);

          userReward.rewards[i].status = expiryDate.isBefore(DateTime.now())
              ? "EXPIRED"
              : userReward.rewards[i].status;

          if (jsonDecode(userReward.rewards[i].remarks)["action"] ==
              "Redemption") {
            userRewardsCards.add(
              UserRewardCard(
                name: rewardDetails.name,
                status: userReward.rewards[i].status,
                dateTime: formattedDate,
              ),
            );
          }
        }
      }

      // Sort the userRewardsCards by status
      // Define priority for each status
      final Map<String, int> statusPriority = {
        "PENDING": 1,
        "CLAIMED": 2,
        "EXPIRED": 3,
      };

      // Sort userRewardsCards based on status priority
      userRewardsCards.sort((a, b) {
        return statusPriority[a.status]!.compareTo(statusPriority[b.status]!);
      });

      if (mounted) {
        setState(() {
          _userRewardCards = userRewardsCards;

          // First 3 rewards
          if (userRewardsCards.length > 3) {
            _userRewardCardsDisplay = userRewardsCards.sublist(0, 3);
          } else {
            _userRewardCardsDisplay = userRewardsCards;
          }
        });
      }
    } catch (e) {
      print('Failed to get rewards');
    }
  }

  Future<void> _getUserActivities(
      ActivityService activityService, String userid) async {
    try {
      // Make the gRPC call to find all user activities
      UserActivities activities =
          await activityService.findAllUserActivities(userid: userid);

      List<Stack> userActivityCards = [];

      // Create a cache for activity
      Map<String, ProtoActivity> activityIdCache = {};

      ClientChannel userChannel = await createUserChannel();
      UserService userService = UserService(userChannel);

      for (int i = activities.useractivities.length - 1; i >= 0; i--) {
        // Get the activity details
        late ProtoActivity activityDetails;

        //Check if the activity is in the cache
        if (activities.useractivities[i].activityid != "") {
          // Vouchers
          if (!activityIdCache
              .containsKey(activities.useractivities[i].activityid)) {
            activityDetails = await activityService
                .findOneActivity(activities.useractivities[i].activityid);
            activityIdCache[activities.useractivities[i].activityid] =
                activityDetails;
          } else {
            activityDetails =
                activityIdCache[activities.useractivities[i].activityid]!;
          }

          // For user activities, we have 3 statuses
          // 1: RSVPed
          // 2. Volunteer
          // 3. Registered

          Color pillColor = activities.useractivities[i].status == 1
              ? const Color(0xFFBCF2BA)
              : activities.useractivities[i].status == 2
                  ? const Color(0xFFD9D9D9)
                  : const Color(0xFFFFA6A6);

          String status = activities.useractivities[i].status == 1
              ? "RSVPed"
              : activities.useractivities[i].status == 2
                  ? "Volunteer"
                  : "Registered";

          List<int> imageBytes = [];
          List<List<int>> images = [[]];

          if (activityDetails.media.isEmpty) {
            imageBytes = await rootBundle
                .load('assets/activity_image.png')
                .then((ByteData data) => data.buffer.asUint8List());

            images = [imageBytes];
          } else {
            final imagePaths = activityDetails.media;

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

          userActivityCards.add(Stack(
            children: [
              ActivityCard(
                id: activityDetails.id,
                name: activityDetails.name,
                location:
                    "${activityDetails.locationline1}, ${activityDetails.locationline2}",
                postalCode: activityDetails.locationpostal,
                noParticipant: activityDetails.noparticipants,
                noVolunteers: activityDetails.novolunteers,
                startDate: activityDetails.startdate,
                endDate: activityDetails.enddate,
                startTime: activityDetails.starttime,
                endTime: activityDetails.endtime,
                media: imageBytes,
                tags: activityDetails.tags,
                organiserId: activityDetails.organiserid,
                description: activityDetails.description,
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
              Align(
                alignment: Alignment.topRight,
                child: Container(
                  margin: const EdgeInsets.only(right: 18),
                  decoration: BoxDecoration(
                    borderRadius: const BorderRadius.only(
                        bottomLeft: Radius.circular(8),
                        bottomRight: Radius.circular(8)),
                    color: pillColor,
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                  child: Text(
                    translate(status),
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontSize: 12,
                        color: Theme.of(context).colorScheme.onPrimary),
                  ),
                ),
              ),
            ],
          ));
        }
      }

      if (mounted) {
        setState(() {
          _userActivityCards = userActivityCards;

          if (userActivityCards.length > 3) {
            _userActivityCardsDisplay = userActivityCards.sublist(0, 3);
          } else {
            _userActivityCardsDisplay = userActivityCards;
          }
        });
      }
    } catch (e) {
      print('Failed to get activities');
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
      return;
    }

    // Get user id

    ClientChannel channel = await createUserChannel();
    UserService userService = UserService(channel);

    RewardService rewardService = RewardService(await createRewardChannel());

    ActivityService activityService =
        ActivityService(await createActivityChannel());

    ProtoUser user = await userService.findOneUser(id: userId);
    if (mounted) {
      setState(() {
        _name = user.firstname;
      });
    }

    await Future.wait([
      _getUserActivities(activityService, userId),
      _getUserRewards(rewardService, userId),
    ]);

    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(120),
        child: TopNav(
          action: "Logout",
          allowBack: true,
        ),
      ),
      body: RefreshIndicator(
        onRefresh: _checkLoginStatus,
        child: Container(
          width: double.infinity,
          color: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 18.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Text(
                    textAlign: TextAlign.start,
                    _name ?? "",
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: Theme.of(context).colorScheme.onPrimary,
                        ),
                  ),
                  const Spacer(),
                  Container(
                    height: 85,
                    width: 85,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.white,
                      ),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    padding: const EdgeInsets.all(0),
                    child: Center(
                      child: SizedBox.expand(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.all(0),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              backgroundColor: Colors.white),
                          onPressed: () => {
                            // Navigate to the QR page
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const ViewQRPage(),
                              ),
                            ),
                          },
                          child: Column(
                            children: [
                              const Spacer(flex: 10),
                              Icon(
                                Icons.qr_code,
                                color: Theme.of(context).colorScheme.tertiary,
                              ),
                              const Spacer(flex: 1),
                              Text(
                                translate("rewards.qr"),
                                maxLines: 1,
                                overflow: TextOverflow.visible,
                                softWrap: false,
                                style: Theme.of(context)
                                    .textTheme
                                    .labelMedium
                                    ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .tertiary),
                              ),
                              const Spacer(flex: 10),
                            ],
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              ),
              // Header for my rewards
              const Divider(
                color: Color(0xFFAEAEAE),
                thickness: 1,
                indent: 50,
                endIndent: 50,
                height: 50,
              ),
              Expanded(
                child: _isLoading
                    ? const Center(
                        child: CircularProgressIndicator(),
                      )
                    : SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  translate("rewards.myrewards.title"),
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelMedium
                                      ?.copyWith(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .onPrimary,
                                          fontSize: 20),
                                ),
                                const Spacer(),
                                // Display all rewards if there are more than 3
                                if (_userRewardCards.length > 3)
                                  TextButton(
                                    onPressed: () {
                                      // Toggle between _userRewardCardsDisplay displaying all and displaying 3
                                      setState(() {
                                        _userRewardCardsDisplay.length > 3
                                            ? _userRewardCardsDisplay =
                                                _userRewardCards.sublist(0, 3)
                                            : _userRewardCardsDisplay =
                                                _userRewardCards;
                                      });
                                    },
                                    child: Text(
                                      _userRewardCardsDisplay.length > 3
                                          ? translate("View less")
                                          : translate("View all"),
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelMedium
                                          ?.copyWith(
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .tertiary,
                                              fontSize: 16),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            _userRewardCards.isEmpty
                                ? const Center(
                                    child: Text(
                                      "No rewards found",
                                      style: TextStyle(
                                        color: Color(0xFFAEAEAE),
                                        fontSize: 16,
                                      ),
                                    ),
                                  )
                                : Column(
                                    children: _userRewardCardsDisplay,
                                  ),
                            const SizedBox(height: 28),
                            Row(
                              children: [
                                Text(
                                  translate("My Activities"),
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelMedium
                                      ?.copyWith(
                                          color: Theme.of(context)
                                              .colorScheme
                                              .onPrimary,
                                          fontSize: 20),
                                ),
                                const Spacer(),
                                // Display all activities if there are more than 3

                                if (_userActivityCards.length > 3)
                                  TextButton(
                                    onPressed: () {
                                      // Toggle between _userActivityCardsDisplay displaying all and displaying 3
                                      setState(
                                        () {
                                          _userActivityCardsDisplay.length > 3
                                              ? _userActivityCardsDisplay =
                                                  _userActivityCards.sublist(
                                                      0, 3)
                                              : _userActivityCardsDisplay =
                                                  _userActivityCards;
                                        },
                                      );
                                    },
                                    child: Text(
                                      _userActivityCardsDisplay.length > 3
                                          ? translate("View less")
                                          : translate("View all"),
                                      style: Theme.of(context)
                                          .textTheme
                                          .labelMedium
                                          ?.copyWith(
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .tertiary,
                                              fontSize: 16),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            _userActivityCards.isEmpty
                                ? const Center(
                                    child: Text(
                                      "No activities found",
                                      style: TextStyle(
                                        color: Color(0xFFAEAEAE),
                                        fontSize: 16,
                                      ),
                                    ),
                                  )
                                : Column(
                                    children: _userActivityCardsDisplay,
                                  ),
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
