import 'dart:async';
import 'dart:convert';

import 'package:built_collection/src/list.dart';
import 'package:built_value/json_object.dart';
import 'package:flutter/material.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:intl/intl.dart';
import 'package:jio_together/api_client/jiotogether_backend/lib/jiotogether_backend.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/pages/gen_user/points_info.dart';
import 'package:jio_together/pages/gen_user/points_redeem.dart';
import 'package:jio_together/services/reward_service.dart';
import 'package:jio_together/services/user_service.dart';
import 'package:jio_together/utils/helper.dart';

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
            : () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: Text(
                        availableQty == 0
                            ? translate("rewards.dialog.unavailable.title")
                            : translate("rewards.dialog.insufficient.title"),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.onPrimary),
                      ),
                      content: Text(
                        availableQty == 0
                            ? translate("rewards.dialog.unavailable.message")
                            : translate(
                                "rewards.dialog.insufficient.message"),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.onPrimary),
                      ),
                      actions: <Widget>[
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop(); // Close the dialog
                          },
                          child: Text(translate("button.continue"),
                              style:
                                  const TextStyle(fontWeight: FontWeight.w500)),
                        ),
                      ],
                    );
                  },
                );
              },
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
            : historyDetails["action"] == "Review"
                ? const Color(0xFFEBA15D)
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
            Expanded(
              flex: 14,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    historyDetails["activity"],
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onPrimary,
                        fontSize: 16),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    DateFormat('dd MMM yyyy').format(
                      DateFormat('dd MMM yyyy', 'en_US').parse(
                        historyDetails["date"],
                      ),
                    ),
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
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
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
            ),
            const Spacer(flex: 2),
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

  Color _linkColor = Colors.blue;

  List<RedeemableRewardCard> _redeemableCards = [];

  List<HistoryCard> _historyCards = [];

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _getRewards(RewardService rewardService) async {
    try {
      // Find all rewards
      final res = await rewardService.searchReward(RewardRewardQueryRequest());

      List<ModelsReward> rewards = res.data as List<ModelsReward>;

      List<RedeemableRewardCard> cards = [];

      for (int i = rewards.length - 1; i >= 0; i--) {
        ModelsReward reward = rewards[i];

        cards.add(
          RedeemableRewardCard(
            id: reward.objectId!,
            name: reward.name,
            points: int.parse(reward.points).abs(),
            availableQty: reward.availableQuantity!,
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
      // Make the call to find all user rewards
      final filterParam = [
        CommonBlock((b) => b
          ..key = "userId"
          ..operation = "eq"
          ..value = JsonObject(userId))
      ];

      final query = RewardUserRewardQueryRequest(
          (b) => b..filterParams = filterParam as ListBuilder<CommonBlock>?);

      final res = await rewardService.searchUserReward(query);

      List<ModelsUserReward> userRewards = res?.data as List<ModelsUserReward>;

      List<HistoryCard> historyCards = [];

      for (int i = userRewards.length - 1; i >= 0; i--) {
        historyCards.add(
          HistoryCard(
            points: userRewards[i].points,
            remarks: userRewards[i].remarks,
          ),
        );
      }

      if (mounted) {
        setState(() {
          _historyCards = historyCards;
        });
      }
    } catch (e) {
      print('Failed to get rewards');
    }
  }

  Future<void> _getUser(String userId) async {
    UserService userService = UserService();
    try {
      // Make the call to get user
      ModelsUser user = await userService.findOne(userId: userId);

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

    RewardService rewardService = RewardService();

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
                )),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 28.0, vertical: 0.0),
              child: InkWell(
                onTapDown: (TapDownDetails details) {
                  setState(
                    () {
                      _linkColor = Colors.blue[200]!;
                    },
                  );
                },
                onTapUp: (TapUpDetails details) {
                  setState(
                    () {
                      _linkColor = Colors.blue;
                    },
                  );
                },
                onTapCancel: () {
                  setState(
                    () {
                      _linkColor = Colors.blue;
                    },
                  );
                },
                onTap: () {
                  // Navigate to new page
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PointsInfoPage(),
                    ),
                  );
                },
                child: RichText(
                  text: TextSpan(
                    children: <InlineSpan>[
                      TextSpan(
                        text: "${translate("rewards.message")} ",
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: Theme.of(context).colorScheme.onPrimary,
                              fontSize: 20,
                            ),
                      ),
                      TextSpan(
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              color: _linkColor,
                              fontSize: 20,
                              decoration: TextDecoration.underline,
                              decorationColor: _linkColor,
                            ),
                        children: <InlineSpan>[
                          TextSpan(
                            text: translate("rewards.how"),
                          ),
                          WidgetSpan(
                            child: Icon(
                              Icons.arrow_forward,
                              color: _linkColor,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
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
