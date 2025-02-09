import 'dart:convert';

import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:intl/intl.dart';
import 'package:jio_together/api_client/jiotogether_backend/lib/jiotogether_backend.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/pages/gen_user/activity_details.dart';
import 'package:jio_together/pages/gen_user/activity_list.dart';
import 'package:jio_together/pages/gen_user/view_qr.dart';
import 'package:jio_together/services/activity_service.dart';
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
                  ? "${translate('rewards.myrewards.expired')} $dateTime"
                  : "${translate('rewards.myrewards.expires')} $dateTime",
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
  String _currentTab = 'rsvp';
  String? _name;

  List<UserRewardCard> _userRewardCards = [];
  List<UserRewardCard> _userRewardCardsDisplay = [];

  Map<String, List<Stack>> _userActivityCards = {
    'rsvp': [],
    'volunteer': [],
    'ended': []
  };

  final Map<String, List<Stack>> _userActivityCardsDisplay = {
    'rsvp': [],
    'volunteer': [],
    'ended': []
  };

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _getUserRewards(
      RewardService rewardService, String userId) async {
    try {
      // Make the call to find all rewards
      final filterParam = [
        CommonBlock((b) => b
          ..key = "userId"
          ..operation = "eq"
          ..value = JsonObject(userId))
      ];

      final query = RewardUserRewardQueryRequest(
          (b) => b..filterParams = filterParam as ListBuilder<CommonBlock>?);

      final res = await rewardService.searchUserReward(query);

      List<UserRewardCard> userRewardsCards = [];

      List<ModelsUserReward> userRewards = res!.data as List<ModelsUserReward>;

      // Create a cache for rewards
      Map<String, ModelsReward> rewardIdCache = {};

      for (int i = userRewards.length - 1; i >= 0; i--) {
        // We have the rewards id, now we need to get the reward name

        // Get the reward details
        late ModelsReward rewardDetails;
        final currentUserReward = userRewards[i];

        //Check if the reward is in the cache
        if (currentUserReward.rewardId != "") {
          // Vouchers
          if (!rewardIdCache.containsKey(currentUserReward.rewardId)) {
            final res = await rewardService.searchReward(
                RewardRewardQueryRequest(
                    (b) => b..objectId = currentUserReward.rewardId));
            rewardDetails = res.data!.first;

            rewardIdCache[currentUserReward.rewardId!] = rewardDetails;
          } else {
            rewardDetails = rewardIdCache[currentUserReward.rewardId]!;
          }

          // Parse the date string to a DateTime object
          // FIXME: Missing expiry date in the reward object
          DateTime dateTime = DateTime.parse(currentUserReward.updatedAt!);

          DateTime expiryDate = DateTime(
            dateTime.year,
            dateTime.month + 6,
            dateTime.day,
          );

          // Format the date to the desired format
          DateFormat formatter = DateFormat('dd MMM yyyy');
          String formattedDate = formatter.format(expiryDate);

          final status = expiryDate.isBefore(DateTime.now())
              ? "EXPIRED"
              : currentUserReward.status;

          if (jsonDecode(currentUserReward.remarks)["action"] ==
              "Redemption") {
            userRewardsCards.add(
              UserRewardCard(
                name: rewardDetails.name,
                status: status,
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
      // Search all user activities belonging to the user
      final filterParam = [
        CommonBlock((b) => b
          ..key = "userId"
          ..operation = "eq"
          ..value = JsonObject(userid))
      ];

      final query = ActivityQueryUserActivityRequest(
          (b) => b..filterParams = filterParam as ListBuilder<CommonBlock>?);

      final res = await activityService.searchUserActivity(query);
      final userActivities = res.data!;

      Map<String, List<Stack>> userActivityCards = {
        'rsvp': [],
        'volunteer': [],
        'ended': []
      };

      // Create a cache for activity
      Map<String, ModelsActivity> activityIdCache = {};

      DateTime now = DateTime.now();
      DateTime nowDate = DateTime(now.year, now.month, now.day);

      for (int i = userActivities.length - 1; i >= 0; i--) {
        // Get the activity details
        late ModelsActivity activityDetails;
        final currentUserActivity = userActivities[i];

        //Check if the activity is in the cache
        if (currentUserActivity.activityId != "") {
          // Vouchers
          if (!activityIdCache
              .containsKey(currentUserActivity.activityId)) {
            final searchActivityRes = await activityService.searchActivity(
                ActivityQueryActivityRequest(
                    (b) => b..objectId = currentUserActivity.activityId));

            activityDetails = searchActivityRes.data!.first;
            activityIdCache[currentUserActivity.activityId] =
                activityDetails;
          } else {
            activityDetails =
                activityIdCache[currentUserActivity.activityId]!;
          }

          // For user activities, we have 3 statuses
          // 1: RSVPed
          // 2. Volunteer
          // 3. Registered

          Color pillColor = currentUserActivity.status == 1
              ? const Color(0xFFBCF2BA)
              : currentUserActivity.status == 2
                  ? const Color(0xFFD9D9D9)
                  : const Color(0xFFFFA6A6);

          String status = currentUserActivity.status == 1
              ? "rsvp"
              : currentUserActivity.status == 2
                  ? "volunteer"
                  : "registered";

          String key =
              currentUserActivity.status == 1 || currentUserActivity.status == 3
              ? "rsvp"
              : "volunteer";

          DateTime endDate =
              DateFormat('dd-MM-yyyy').parse(activityDetails.endDate);

          key = nowDate.isAfter(endDate) ? "ended" : key;

          userActivityCards[key]!.add(Stack(
            children: [
              ActivityCard(
                activity: activityDetails,
                onClick: (activityDetails) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ActivityDetailsPage(
                        activity: activityDetails,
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
                    translate("home.activitystatus.$status"),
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

          for (String key in userActivityCards.keys) {
            if (userActivityCards[key]!.length > 3) {
              _userActivityCardsDisplay[key] =
                  userActivityCards[key]!.sublist(0, 3);
            } else {
              _userActivityCardsDisplay[key] = userActivityCards[key]!;
            }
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
    UserService userService = UserService();
    RewardService rewardService = RewardService();
    ActivityService activityService = ActivityService();

    ModelsUser user = await userService.findOne(userId: userId);

    if (mounted) {
      setState(() {
        _name = user.firstName;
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
          secondaryAction: "Language",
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
                  ),
                ],
              ),
              const SizedBox(height: 20),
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
                                Container(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 12),
                                  child: Text(
                                    translate("profile.activityheader"),
                                    style: Theme.of(context)
                                        .textTheme
                                        .labelMedium
                                        ?.copyWith(
                                            color: Theme.of(context)
                                                .colorScheme
                                                .onPrimary,
                                            fontSize: 20),
                                  ),
                                ),

                                const Spacer(),
                                // Display all activities if there are more than 3

                                if (_userActivityCards[_currentTab]!.length > 3)
                                  TextButton(
                                    onPressed: () {
                                      // Toggle between _userActivityCardsDisplay displaying all and displaying 3
                                      setState(
                                        () {
                                          _userActivityCardsDisplay[
                                                          _currentTab]!
                                                      .length >
                                                  3
                                              ? _userActivityCardsDisplay[
                                                      _currentTab] =
                                                  _userActivityCards[
                                                          _currentTab]!
                                                      .sublist(0, 3)
                                              : _userActivityCardsDisplay[
                                                      _currentTab] =
                                                  _userActivityCards[
                                                      _currentTab]!;
                                        },
                                      );
                                    },
                                    child: Text(
                                      _userActivityCardsDisplay[_currentTab]!
                                                  .length >
                                              3
                                          ? translate("profile.viewless")
                                          : translate("profile.viewall"),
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
                            const SizedBox(height: 18),
                            IntrinsicHeight(
                              child: SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      const SizedBox(width: 12),
                                      GestureDetector(
                                        onTap: () => setState(() {
                                          _currentTab = 'rsvp';
                                        }),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            border: _currentTab == 'rsvp'
                                                ? const Border(
                                                    bottom: BorderSide(
                                                      color: Color(0xFFFF3F25),
                                                      width: 1.5,
                                                    ),
                                                  )
                                                : null,
                                          ),
                                          margin: const EdgeInsets.symmetric(
                                              horizontal: 6),
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 6, vertical: 12),
                                          child: Text(
                                            translate(
                                                "profile.activitytabs.rsvp"),
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium
                                                ?.copyWith(
                                                    color: _currentTab == 'rsvp'
                                                        ? Theme.of(context)
                                                            .colorScheme
                                                            .tertiary
                                                        : Theme.of(context)
                                                            .colorScheme
                                                            .onPrimary,
                                                    fontSize: 15),
                                          ),
                                        ),
                                      ),
                                      const VerticalDivider(
                                        color: Color(0xFFAEAEAE),
                                        endIndent: 10,
                                      ),
                                      GestureDetector(
                                        onTap: () => setState(() {
                                          _currentTab = 'volunteer';
                                        }),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            border: _currentTab == 'volunteer'
                                                ? const Border(
                                                    bottom: BorderSide(
                                                      color: Color(0xFFFF3F25),
                                                      width: 1.5,
                                                    ),
                                                  )
                                                : null,
                                          ),
                                          margin: const EdgeInsets.symmetric(
                                              horizontal: 6),
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 6, vertical: 12),
                                          child: Text(
                                            translate(
                                                "profile.activitytabs.volunteer"),
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium
                                                ?.copyWith(
                                                    color: _currentTab ==
                                                            'volunteer'
                                                        ? Theme.of(context)
                                                            .colorScheme
                                                            .tertiary
                                                        : Theme.of(context)
                                                            .colorScheme
                                                            .onPrimary,
                                                    fontSize: 15),
                                          ),
                                        ),
                                      ),
                                      const VerticalDivider(
                                        color: Color(0xFFAEAEAE),
                                        endIndent: 10,
                                      ),
                                      GestureDetector(
                                        onTap: () => setState(() {
                                          _currentTab = 'ended';
                                        }),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            border: _currentTab == 'ended'
                                                ? const Border(
                                                    bottom: BorderSide(
                                                      color: Color(0xFFFF3F25),
                                                      width: 1.5,
                                                    ),
                                                  )
                                                : null,
                                          ),
                                          margin: const EdgeInsets.symmetric(
                                              horizontal: 6),
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 6, vertical: 12),
                                          child: Text(
                                            translate(
                                                "profile.activitytabs.ended"),
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodyMedium
                                                ?.copyWith(
                                                    color:
                                                        _currentTab == 'ended'
                                                            ? Theme.of(context)
                                                                .colorScheme
                                                                .tertiary
                                                            : Theme.of(context)
                                                                .colorScheme
                                                                .onPrimary,
                                                    fontSize: 15),
                                          ),
                                        ),
                                      ),
                                    ],
                                  )),
                            ),
                            const SizedBox(height: 12),
                            _userActivityCards[_currentTab]!.isEmpty
                                ? Center(
                                    child: Text(
                                      translate("profile.noactivities"),
                                      style: const TextStyle(
                                        color: Color(0xFFAEAEAE),
                                        fontSize: 16,
                                      ),
                                    ),
                                  )
                                : Column(
                                    children:
                                        _userActivityCardsDisplay[_currentTab]!,
                                  ),
                            const SizedBox(height: 38),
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
                                          ? translate("profile.viewless")
                                          : translate("profile.viewall"),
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
                                ? Center(
                                    child: Text(
                                      translate("profile.norewards"),
                                      style: const TextStyle(
                                        color: Color(0xFFAEAEAE),
                                        fontSize: 16,
                                      ),
                                    ),
                                  )
                                : Column(
                                    children: _userRewardCardsDisplay,
                                  ),
                            const SizedBox(height: 28),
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
