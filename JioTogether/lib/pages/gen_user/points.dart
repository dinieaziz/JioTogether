import 'dart:convert';

import 'package:flutter_translate/flutter_translate.dart';
import 'package:grpc/grpc.dart';
import 'package:intl/intl.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/pages/gen_user/points_redeem.dart';
import 'package:jio_together/pages/gen_user/view_qr.dart';
import 'package:jio_together/services/grpc/reward/index.dart';
import 'package:jio_together/services/grpc/user/user.pb.dart';
import 'package:jio_together/services/reward_service.dart';
import 'package:jio_together/services/user_service.dart';
import 'package:jio_together/utils/helper.dart';
import 'package:flutter/material.dart';
import 'dart:async';

class RedeemableRewardCard extends StatelessWidget {
  final String id;
  final String name;
  final int points;
  final int availableQty;
  final int qty;
  final int availablePoints;

  const RedeemableRewardCard({
    super.key,
    required this.id,
    required this.name,
    required this.points,
    required this.availableQty,
    required this.qty,
    required this.availablePoints,
  });

  @override
  Widget build(BuildContext context) {
    bool sufficientPoints = (points <= availablePoints);

    return Card(
      color: availableQty == 0 || !sufficientPoints
          ? const Color(0xFFC7C7C7)
          : const Color(0xFFFFFEFD),
      child: InkWell(
        borderRadius: BorderRadius.circular(8),
        splashColor: const Color(0xFFAEAEAE),
        onTap: availableQty != 0 && sufficientPoints
            ? () async {
                // Navigate to new page
                final outcome = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => RedemptionPage(
                        rewardId: id, availablePoints: availablePoints),
                  ),
                );

                if (outcome == "redeemed") {
                  // Refresh the page
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PointsPage(),
                    ),
                  );
                }
              }
            : null,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 18.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: availableQty == 0
                          ? const Color(0xFFAEAEAE)
                          : sufficientPoints
                              ? const Color(0xFFFF3F25)
                              : const Color(0xFF0C1619),
                      fontWeight: FontWeight.w500,
                    ),
              ),
              const SizedBox(height: 12),
              RichText(
                  text: TextSpan(
                      style: DefaultTextStyle.of(context).style,
                      children: <TextSpan>[
                    TextSpan(
                        text:
                            '$points ${translate("rewards.redeemable.points")}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            color: availableQty == 0
                                ? const Color(0xFFAEAEAE)
                                : const Color(0xFF0C1619))),
                    if (!sufficientPoints && availableQty != 0)
                      TextSpan(
                          text:
                              " ${translate('rewards.redeemable.insufficient')}",
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color:
                                      Theme.of(context).colorScheme.tertiary)),
                  ])),
              Text(
                '$availableQty ${translate("rewards.redeemable.of")} $qty ${translate("rewards.redeemable.available")}',
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: availableQty == 0
                          ? const Color(0xFFAEAEAE)
                          : const Color(0xFF0C1619),
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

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

class HistoryCard extends StatelessWidget {
  final String points;
  final String remarks;

  const HistoryCard({super.key, required this.points, required this.remarks});

  @override
  Widget build(BuildContext context) {
    var historyDetails = jsonDecode(remarks);

    Color pillColor = historyDetails["action"] == "Volunteer"
        ? const Color(0xFFBCF2BA)
        : historyDetails["action"] == "Participant"
            ? const Color(0xFFD9D9D9)
            : const Color(0xFFFFA6A6);

    IconData icon = historyDetails["action"] == "Volunteer"
        ? Icons.volunteer_activism
        : historyDetails["action"] == "Participant"
            ? Icons.person
            : historyDetails["action"] == "Review"
                ? Icons.thumb_up
                : Icons.sell;

    return Card(
      margin:
          const EdgeInsets.only(bottom: 12, left: 4.0, right: 4.0, top: 4.0),
      color: Colors.transparent,
      elevation: 0,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 18.0),
        child: Row(
          children: [
            Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey[400]!,
                        blurRadius: 5.0,
                      ),
                    ]),
                child: Center(
                  child: Icon(
                    icon,
                    color: Theme.of(context).colorScheme.tertiary,
                  ),
                )),
            const Spacer(flex: 1),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  historyDetails["activity"],
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onPrimary,
                      fontSize: 16),
                ),
                const SizedBox(height: 6),
                Text(
                  DateFormat('dd MMM yyyy').format(
                      DateFormat('dd MMM yyyy', 'en_US')
                          .parse(historyDetails["date"])),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: Theme.of(context).colorScheme.onPrimary,
                      fontSize: 16),
                ),
                const SizedBox(height: 2),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: pillColor,
                  ),
                  padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  child: Text(
                    translate(
                        "rewards.history.status.${historyDetails["action"]}"),
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                        fontSize: 12,
                        color: Theme.of(context).colorScheme.onPrimary),
                  ),
                ),
              ],
            ),
            const Spacer(flex: 4),
            Text(
              points,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: Theme.of(context).colorScheme.onPrimary,
                  fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}

class PointsPage extends StatefulWidget {
  const PointsPage({super.key});

  @override
  State<PointsPage> createState() {
    return _PointsPageState();
  }
}

class _PointsPageState extends State<PointsPage> {
  bool _isLoading = true;
  int _points = -1;

  List<RedeemableRewardCard> _redeemableCards = [];
  List<UserRewardCard> _userRewardCards = [];
  List<HistoryCard> _historyCards = [];

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _getRewards(RewardService rewardService) async {
    try {
      // Find all rewards
      Rewards rewards = await rewardService.findAllRewards();
      List<RedeemableRewardCard> cards = [];

      for (int i = rewards.rewards.length - 1; i >= 0; i--) {
        ProtoReward reward = rewards.rewards[i];

        cards.add(
          RedeemableRewardCard(
            id: reward.id,
            name: reward.name,
            points: int.parse(reward.points).abs(),
            availableQty: reward.availableQuantity,
            qty: reward.quantity,
            availablePoints: _points,
          ),
        );

        cards.sort((a, b) {
          if (a.availableQty == 0 && b.availableQty != 0) {
            return 1;
          } else if (a.availableQty != 0 && b.availableQty == 0) {
            return -1;
          } else {
            return a.points.compareTo(b.points);
          }
        });

        if (mounted) {
          setState(() {
            _redeemableCards = cards;
          });
        }
      }
    } catch (e) {
      print('Failed to get rewards');
    }
  }

  Future<void> _getUserRewards(
      RewardService rewardService, String userId) async {
    try {
      // Make the gRPC call to find all rewards
      UserRewards userReward = await rewardService
          .getUserRewards(UserRewardsRequest(userid: userId));

      List<UserRewardCard> userRewardsCards = [];
      List<HistoryCard> historyCards = [];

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

        historyCards.add(
          HistoryCard(
            points: userReward.rewards[i].points,
            remarks: userReward.rewards[i].remarks,
          ),
        );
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
          _historyCards = historyCards;
        });
      }
    } catch (e) {
      print('Failed to get rewards');
    }
  }

  Future<void> _getUser(String userId) async {
    ClientChannel userChannel = await createUserChannel();
    UserService userService = UserService(userChannel);
    try {
      // Make the gRPC call to user
      ProtoUser user = await userService.findOneUser(id: userId);

      // set state of points
      setState(() {
        _points = user.points;
      });
    } catch (e) {
      print('Failed to get user');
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

    ClientChannel rewardsChannel = await createRewardChannel();
    RewardService rewardService = RewardService(rewardsChannel);

    // We wait for this first so that we can get the user's points
    await _getUser(userId);

    await Future.wait([
      _getRewards(rewardService),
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 28.0, vertical: 0.0),
              child: Text(
                translate("rewards.title"),
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onPrimary,
                    fontSize: 38),
              ),
            ),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 28.0, vertical: 0.0),
              child: Text(
                translate("rewards.message"),
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Theme.of(context).colorScheme.onPrimary,
                    fontSize: 20),
              ),
            ),
            const SizedBox(height: 20),
            _isLoading
                ? const Center(child: CircularProgressIndicator())
                : Expanded(
                    child: SingleChildScrollView(
                      child: Container(
                        decoration: const BoxDecoration(color: Colors.white),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 28.0, vertical: 0.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Current points header
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 0.0, vertical: 20.0),
                              child: Row(
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(translate("rewards.current"),
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelMedium
                                              ?.copyWith(
                                                  color: Theme.of(context)
                                                      .colorScheme
                                                      .onPrimary,
                                                  fontSize: 20)),
                                      Text(_points.toString(),
                                          style: Theme.of(context)
                                              .textTheme
                                              .labelMedium
                                              ?.copyWith(
                                                  color: Theme.of(context)
                                                      .colorScheme
                                                      .tertiary,
                                                  fontSize: 20)),
                                    ],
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
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                              backgroundColor: Colors.white),
                                          onPressed: () => {
                                            // Navigate to the QR page
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (context) =>
                                                    const ViewQRPage(),
                                              ),
                                            ),
                                          },
                                          child: Column(
                                            children: [
                                              const Spacer(flex: 10),
                                              Icon(
                                                Icons.qr_code,
                                                color: Theme.of(context)
                                                    .colorScheme
                                                    .tertiary,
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
                            ),

                            // Header for redeemable rewards
                            Text(
                              translate("rewards.redeemable.title"),
                              style: Theme.of(context)
                                  .textTheme
                                  .labelMedium
                                  ?.copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onPrimary,
                                      fontSize: 20),
                            ),
                            const SizedBox(height: 8),
                            // Redeemable cards
                            SingleChildScrollView(
                              child: Column(
                                children: _redeemableCards,
                              ),
                            ),
                            const SizedBox(height: 8),

                            const SizedBox(height: 18),
                            // Header for my rewards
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
                            const SizedBox(height: 8),

                            SingleChildScrollView(
                              child: Column(
                                children: _userRewardCards,
                              ),
                            ),

                            // My rewards cards
                            const SizedBox(height: 24),

                            // Header for history
                            Text(
                              translate("rewards.history.title"),
                              style: Theme.of(context)
                                  .textTheme
                                  .labelMedium
                                  ?.copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onPrimary,
                                      fontSize: 20),
                            ),

                            // History cards
                            SingleChildScrollView(
                              child: Column(
                                children: _historyCards,
                              ),
                            ),
                            const SizedBox(height: 38),
                          ],
                        ),
                      ),
                    ),
                  )
          ],
        ),
      ),
    );
  }
}
