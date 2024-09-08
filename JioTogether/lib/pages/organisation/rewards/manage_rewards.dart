import 'dart:ui';

import 'package:jio_together/components/fab.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/pages/organisation/rewards/create_rewards.dart';
import 'package:jio_together/pages/organisation/scanner.dart';
import 'package:jio_together/utils/check_login.dart';
import 'package:flutter/material.dart';
import 'dart:async';

class Reward {
  final String name;
  final String description;
  final int quantity;
  final int availableQty;
  final int points;

  Reward({
    required this.name,
    required this.description,
    required this.quantity,
    required this.availableQty,
    required this.points,
  });
}

// Temp mock objects for Reward class
final List<Reward> rewards = [
  Reward(
    name: '\$10 Fairprice Voucher',
    description: '\$10 Fairprice Voucher',
    quantity: 10,
    availableQty: 5,
    points: 100,
  ),
  Reward(
    name: '\$10 Fairprice Voucher',
    description: '\$10 Fairprice Voucher',
    quantity: 10,
    availableQty: 5,
    points: 100,
  ),
  Reward(
    name: '\$10 Fairprice Voucher',
    description: '\$10 Fairprice Voucher',
    quantity: 10,
    availableQty: 5,
    points: 100,
  ),
  Reward(
    name: '\$10 Fairprice Voucher',
    description: '\$10 Fairprice Voucher',
    quantity: 10,
    availableQty: 5,
    points: 100,
  ),
  Reward(
    name: '\$10 Fairprice Voucher',
    description: '\$10 Fairprice Voucher',
    quantity: 10,
    availableQty: 0,
    points: 100,
  ),
  Reward(
    name: '\$10 CapitaMall Voucher',
    description: '\$10 CapitaMall Voucher',
    quantity: 5,
    availableQty: 2,
    points: 200,
  ),
  Reward(
    name: '\$20 Fairprice Voucher',
    description: '\$20 Fairprice Voucher',
    quantity: 8,
    availableQty: 8,
    points: 150,
  )
];

class RewardCard extends StatelessWidget {
  final String name;
  final int availableQty;
  final int qty;

  const RewardCard({
    super.key,
    required this.name,
    required this.availableQty,
    required this.qty,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
        color: availableQty == 0
            ? const Color(0xFFC7C7C7)
            : const Color(0xFFFFFEFD),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 18.0),
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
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
          ]),
        ));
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
    List<RewardCard> cards = [];
    // TODO

    for (int i = rewards.length - 1; i >= 0; i--) {
      cards.add(
        RewardCard(
          name: rewards[i].name,
          availableQty: rewards[i].availableQty,
          qty: rewards[i].quantity,
        ),
      );
    }
    if (mounted) {
      setState(() {
        _cards = List<RewardCard>.from(cards);
        _isLoading = false;
      });
    }
  }

  Future<void> _checkLoginStatus() async {
    userId = await isLoggedIn();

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
          child: Stack(alignment: const Alignment(1.0, 1.0), children: [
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
                            padding: const EdgeInsets.all(18),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.5),
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: SizedBox(
                              height: 120,
                              width: 160,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  SizedBox(
                                    height: 50,
                                    width: 160,
                                    child: TextButton(
                                      onPressed: () => {
                                        setState(() {
                                          _showActionModal = !_showActionModal;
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
                                                color: const Color(0xFF0C1619),
                                                fontWeight: FontWeight.w500,
                                                fontSize: 16),
                                      ),
                                    ),
                                  ),
                                  const Divider(
                                      color: Color(0xFFDCDCDC), height: 4),
                                  SizedBox(
                                    height: 50,
                                    width: 160,
                                    child: TextButton(
                                      onPressed: () async => {
                                        setState(() {
                                          _showActionModal = !_showActionModal;
                                        }),
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => ScannerPage(
                                              organisationId: userId.toString(),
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
                                        "Scan QR Code",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodySmall
                                            ?.copyWith(
                                                color: const Color(0xFF0C1619),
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
          ])),
    );
  }
}
