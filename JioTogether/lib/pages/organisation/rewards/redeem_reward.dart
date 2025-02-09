import 'dart:async';

import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:flutter/material.dart';
import 'package:jio_together/api_client/jiotogether_backend/lib/jiotogether_backend.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/services/reward_service.dart';
import 'package:jio_together/utils/helper.dart';

class UserRedemptionCard extends StatefulWidget {
  final TextEditingController controller;
  final ModelsReward reward;
  final int count;

  const UserRedemptionCard({
    super.key,
    required this.controller,
    required this.reward,
    required this.count,
  });

  @override
  _UserRedemptionCardState createState() => _UserRedemptionCardState();
}

class _UserRedemptionCardState extends State<UserRedemptionCard> {
  @override
  void initState() {
    super.initState();
    widget.controller.text = widget.count.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 18.0),
          child: Row(
            children: [
              SizedBox(
                width: 120,
                child: Text(
                  overflow: TextOverflow.ellipsis,
                  maxLines: 3,
                  widget.reward.name,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: const Color(0xFF0C1619),
                        fontSize: 16,
                      ),
                ),
              ),
              const Spacer(),
              SizedBox(
                width: 45,
                height: 45,
                child: SizedBox.expand(
                  child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.all(0),
                        elevation: 5,
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: widget.controller.text == "0"
                          ? null
                          : () {
                              setState(
                                () {
                                  widget.controller.text =
                                      (int.parse(widget.controller.text) - 1)
                                          .toString();
                                },
                              );
                            },
                      child: const Icon(Icons.remove)),
                ),
              ),
              SizedBox(
                width: 65,
                child: TextField(
                  textAlign: TextAlign.center,
                  readOnly: true,
                  controller: widget.controller,
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: const Color(0xFF0C1619),
                          fontSize: 16,
                        ),
                  ),
                ),
              ),
              SizedBox(
                width: 45,
                height: 45,
                child: SizedBox.expand(
                  child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.all(0),
                        elevation: 5,
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: widget.controller.text ==
                              widget.count.toString()
                          ? null
                          : () {
                              setState(
                                () {
                                  widget.controller.text =
                                      (int.parse(widget.controller.text) + 1)
                                          .toString();
                                },
                              );
                            },
                      child: const Icon(Icons.add)),
                ),
              ),
            ],
          )),
    );
  }
}

class RedeemRewardPage extends StatefulWidget {
  final String userId;
  final String name;

  const RedeemRewardPage({super.key, required this.userId, required this.name});

  @override
  State<RedeemRewardPage> createState() {
    return _RedeemRewardPageState();
  }
}

class _RedeemRewardPageState extends State<RedeemRewardPage> {
  List<UserRedemptionCard> _userRedemptionCards = [];
  Map<String, List<String>> _userRewardids = {};

  bool _isLoading = true;
  bool _isRedeeming = false;

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();

    _fetchUserRewards();
  }

  Future<void> _fetchUserRewards() async {
    // Fetch from userRewards
    final rewardService = RewardService();

    Map<String, int> rewardCountMap = {};
    Map<String, ModelsReward> rewardDetailsMap = {};
    Map<String, TextEditingController> rewardControllerMap = {};
    Map<String, List<String>> userRewardids = {};
    List<UserRedemptionCard> userRedemptionCards = [];

    try {
      final filterParam = [
        CommonBlock((b) => b
          ..key = "userId"
          ..operation = "eq"
          ..value = JsonObject(widget.userId))
      ];

      final query = RewardUserRewardQueryRequest(
          (b) => b..filterParams = filterParam as ListBuilder<CommonBlock>?);

      final userRewards = await rewardService.searchUserReward(query);

      for (ModelsUserReward reward in userRewards?.data?.toList() ?? []) {
        if (reward.status != "PENDING") {
          continue;
        }

        // Check if the rewardId already exists in the map
        if (rewardCountMap.containsKey(reward.rewardId)) {
          // Increment the count for the existing rewardId
          rewardCountMap[reward.rewardId!] =
              rewardCountMap[reward.rewardId]! + 1;

          userRewardids[reward.rewardId]?.add(reward.objectId!);
        } else {
          // Add the new rewardId to the map with count 1
          rewardCountMap[reward.rewardId!] = 1;
          userRewardids[reward.rewardId!] = [reward.objectId!];

          // Also find the details
          // Use reward ids to fetch rewards
          final rewardDetails =
              await rewardService.searchReward(
              RewardRewardQueryRequest((b) => b..objectId = reward.rewardId));

          rewardDetailsMap[reward.rewardId!] = rewardDetails.data!.first;
          rewardControllerMap[reward.rewardId!] = TextEditingController();
        }
      }

      if (rewardCountMap.isEmpty) {
        // Show a message that there are no rewards
        setState(() {
          _isLoading = false;
        });

        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text("Reward redemption",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onPrimary)),
              content: RichText(
                text: TextSpan(
                  style: DefaultTextStyle.of(context).style,
                  children: <TextSpan>[
                    TextSpan(
                      text: "No pending rewards!",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.onPrimary),
                    ),
                  ],
                ),
              ),
              actions: <Widget>[
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).pop();
                    Navigator.of(context).pop();
                  },
                  child: const Text('Continue',
                      style: TextStyle(fontWeight: FontWeight.w500)),
                ),
              ],
            );
          },
        );

        return;
      }

      for (var rewardId in rewardCountMap.keys) {
        userRedemptionCards.add(
          UserRedemptionCard(
              controller: rewardControllerMap[rewardId]!,
              reward: rewardDetailsMap[rewardId]!,
              count: rewardCountMap[rewardId]!),
        );
      }

      setState(() {
        _userRedemptionCards = userRedemptionCards;
        _userRewardids = userRewardids;
        _isLoading = false;
      });
    } catch (e) {
      print('Error fetching user rewards: $e');
    }
  }

  Future<void> _redeemRewards() async {
    // Check if any rewards are selected
    bool isAnySelected = false;
    for (var card in _userRedemptionCards) {
      if (card.controller.text != "0") {
        isAnySelected = true;
        break;
      }
    }

    if (!isAnySelected) {
      // Show a message that there are no rewards
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Reward redemption",
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onPrimary)),
            content: RichText(
              text: TextSpan(
                style: DefaultTextStyle.of(context).style,
                children: <TextSpan>[
                  TextSpan(
                    text: "Please select at least one reward to redeem!",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onPrimary),
                  ),
                ],
              ),
            ),
            actions: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
                },
                child: const Text('Continue',
                    style: TextStyle(fontWeight: FontWeight.w500)),
              ),
            ],
          );
        },
      );

      return;
    }

    setState(() {
      _isRedeeming = true;
    });

    // Redeem the rewards
    final rewardService = RewardService();

    try {
      for (var card in _userRedemptionCards) {
        if (card.controller.text == "0") {
          // Skip if the count is 0
          continue;
        }

        // Number of rewards to redeem
        int count = int.parse(card.controller.text);

        // Find the rewardId
        String rewardId = card.reward.objectId!;

        // Use reward ids to find user rewards ids from the map
        List<String> userRewards = _userRewardids[rewardId]!;

        // Create a list of futures
        List<Future> rewardFutures = [];

        // Add each reward collection as a future to the list
        for (int i = 0; i < count; i++) {
          rewardFutures.add(
            rewardService.collectUserReward(
              RewardSingleUserRewardRequest(
                  (b) => b..userRewardId = userRewards[i]),
            ),
          );
        }

        // Wait for all futures to complete
        await Future.wait(rewardFutures);
      }

      // Show a message that the rewards have been redeemed
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(
              "Reward redemption",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
            ),
            content: RichText(
              text: TextSpan(
                style: DefaultTextStyle.of(context).style,
                children: <TextSpan>[
                  TextSpan(
                    text: "Rewards redeemed successfully!",
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.onPrimary,
                        ),
                  ),
                ],
              ),
            ),
            actions: <Widget>[
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop();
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
      print('Error redeeming rewards: $e');
    } finally {
      setState(() {
        _isRedeeming = false;
      });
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
        padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 0.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              textAlign: TextAlign.start,
              "Redeem for: ${widget.name}",
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 18),
            _isLoading
                ? Container(
                    padding: const EdgeInsets.only(top: 16),
                    child: const Center(child: CircularProgressIndicator()),
                  )
                : Column(
                    children: [
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            children: _userRedemptionCards,
                          ),
                        ),
                      ),
                    ],
                  ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              height: 60.0,
              child: ElevatedButton(
                onPressed: _redeemRewards,
                style: ElevatedButton.styleFrom(
                  elevation: 5,
                  backgroundColor: Theme.of(context).primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: _isRedeeming
                    ? const CircularProgressIndicator(
                        color: Colors.white,
                      )
                    : Text("Redeem",
                        style: Theme.of(context).textTheme.bodyMedium),
              ),
            ),
            const SizedBox(height: 150),
          ],
        ),
      ),
    );
  }
}
