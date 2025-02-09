import 'dart:async';
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:jio_together/api_client/jiotogether_backend/lib/jiotogether_backend.dart';
import 'package:jio_together/components/fab.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/pages/organisation/rewards/create_rewards.dart';
import 'package:jio_together/pages/organisation/rewards/edit_rewards.dart';
import 'package:jio_together/pages/organisation/scanner.dart';
import 'package:jio_together/services/reward_service.dart';
import 'package:jio_together/utils/helper.dart';

class RewardCard extends StatelessWidget {
  final String id;
  final String name;
  final String description;
  final int availableQty;
  final int qty;
  final String points;

  const RewardCard({
    super.key,
    required this.id,
    required this.name,
    required this.description,
    required this.availableQty,
    required this.qty,
    required this.points,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color:
          availableQty == 0 ? const Color(0xFFC7C7C7) : const Color(0xFFFFFEFD),
      child: InkWell(
        onTap: () => {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => EditRewardsPage(
                id: id,
                name: name,
                description: description,
                points: points,
                availableQty: availableQty,
                qty: qty,
              ),
            ),
          ),
        },
        borderRadius: BorderRadius.circular(8),
        splashColor: const Color(0xFFAEAEAE),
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
                          : const Color(0xFFFF3F25),
                      fontWeight: FontWeight.w500,
                    ),
              ),
              const SizedBox(height: 28),
              Text('$availableQty of $qty available',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: availableQty == 0
                          ? const Color(0xFFAEAEAE)
                          : const Color(0xFF0C1619))),
            ],
          ),
        ),
      ),
    );
  }
}

class ManageRewardsPage extends StatefulWidget {
  const ManageRewardsPage({super.key});

  @override
  State<ManageRewardsPage> createState() {
    return _ManageRewardsPageState();
  }
}

class _ManageRewardsPageState extends State<ManageRewardsPage> {
  List<RewardCard> _cards = [];
  bool _isLoading = true;
  bool _showActionModal = false;

  String? userId;

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();

    // Check for rewards
    _fetchAllRewardsEntries();
  }

  void _fetchAllRewardsEntries() async {
    try {
      // Fetch rewards from the database
      List<RewardCard> cards = [];

      final rewardService = RewardService();
      RewardRewardQueryResponse rewards =
          await rewardService.searchReward(RewardRewardQueryRequest());

      if (rewards.data == null) {
        return;
      }

      for (int i = rewards.data!.length - 1; i >= 0; i--) {
        final reward = rewards.data![i];

        cards.add(
          RewardCard(
            id: reward.objectId!,
            name: reward.name,
            description: reward.description,
            availableQty: reward.availableQuantity ?? 0,
            qty: reward.quantity,
            points: reward.points,
          ),
        );
      }

      // Sort cards first by availableQty (move availableQty == 0 to the end)
      // and then by name in alphabetical order
      cards.sort((a, b) {
        if (a.availableQty == 0 && b.availableQty != 0) {
          return 1;
        } else if (a.availableQty != 0 && b.availableQty == 0) {
          return -1;
        } else {
          return a.name.compareTo(b.name);
        }
      });

      if (mounted) {
        setState(() {
          _cards = List<RewardCard>.from(cards);
          _isLoading = false;
        });
      }
    } catch (e) {
      print(e);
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
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(120),
        child: TopNav(action: "Home"),
      ),
      body: GestureDetector(
        onTap: () {
          setState(() {
            _showActionModal = false;
          });
        },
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
            children: [
              Text(
                textAlign: TextAlign.start,
                "Manage Rewards",
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              const SizedBox(height: 18),
              _isLoading
                  ? Container(
                      padding: const EdgeInsets.only(top: 16),
                      child: const Center(child: CircularProgressIndicator()),
                    )
                  : Flexible(
                      child: SingleChildScrollView(
                        child: Column(
                          children: _cards,
                        ),
                      ),
                    ),
              const SizedBox(
                height: 30,
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: Align(
        alignment: const Alignment(0.95, 0.95),
        child: SizedBox(
          height: 400,
          child: Stack(
            alignment: const Alignment(1.0, 1.0),
            children: [
              Transform.translate(
                offset: const Offset(0, -70.0),
                child: _showActionModal
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(18),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(
                            sigmaX: 2.0,
                            sigmaY: 2.0,
                          ),
                          child: Material(
                            color: Colors.white.withOpacity(0.6),
                            elevation: 20,
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.5),
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: SizedBox(
                                height: 150,
                                width: 160,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    SizedBox(
                                      height: 60,
                                      width: 160,
                                      child: TextButton(
                                        onPressed: () => {
                                          setState(() {
                                            _showActionModal =
                                                !_showActionModal;
                                          }),
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  const CreateRewardsPage(),
                                            ),
                                          ),
                                        },
                                        style: TextButton.styleFrom(
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                        ),
                                        child: Text(
                                          "Add New",
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(
                                                  color:
                                                      const Color(0xFF0C1619),
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 16),
                                        ),
                                      ),
                                    ),
                                    const Divider(
                                        color: Color(0xFFDCDCDC), height: 4),
                                    SizedBox(
                                      height: 60,
                                      width: 160,
                                      child: TextButton(
                                        onPressed: () async => {
                                          setState(() {
                                            _showActionModal =
                                                !_showActionModal;
                                          }),
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) => ScannerPage(
                                                organisationId:
                                                    userId.toString(),
                                                action: "redeem",
                                              ),
                                            ),
                                          ),
                                        },
                                        style: TextButton.styleFrom(
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                        ),
                                        child: Text(
                                          "Redeem reward",
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(
                                                  color:
                                                      const Color(0xFF0C1619),
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 16),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      )
                    : null,
              ),
              RotatingButton(
                action: () => {
                  setState(() {
                    _showActionModal = !_showActionModal;
                  })
                },
                isModalVisible: _showActionModal,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
