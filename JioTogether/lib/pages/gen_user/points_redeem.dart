import 'package:grpc/grpc.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/services/reward_service.dart';
import 'package:jio_together/utils/check_login.dart';
import 'package:jio_together/services/grpc/reward/index.dart';

class RedemptionPage extends StatefulWidget {
  final String rewardId;

  const RedemptionPage({super.key, required this.rewardId});

  @override
  State<RedemptionPage> createState() {
    return _RedemptionPageState();
  }
}

class _RedemptionPageState extends State<RedemptionPage> {
  String _name = '';
  String _description = '';
  String _qty = '';
  String _availableQty = '';
  int _points = 0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _getRewardDetails() async {
    ClientChannel channel = await createRewardChannel();

    final rewardService = RewardService(channel);

    try {
      final rewardDetails = await rewardService.findOneReward(
        widget.rewardId,
      );

      print(rewardDetails);

      if (mounted) {
        setState(() {
          _name = rewardDetails.name;
          _description = rewardDetails.description;
          _qty = rewardDetails.quantity.toString();
          _availableQty = rewardDetails.availableQuantity.toString();
          _points = int.parse(rewardDetails.points);
          _isLoading = false;
        });
      }
    } catch (e) {
      print('Error getting reward details: $e');
    } finally {
      channel.shutdown();
    }
  }

  Future<void> _redeemReward() async {
    ClientChannel channel = await createRewardChannel();

    final rewardService = RewardService(channel);

    try {
      String? userId = await getUserId();

      // Get the current date
      DateTime now = DateTime.now();
      DateFormat formatter = DateFormat('d MMM y');
      String formattedDate = formatter.format(now);

      print(widget.rewardId);
      print(userId);

      final rewardDetails = await rewardService.redeemReward(
        RedeemRequest(
            userid: userId,
            rewardid: widget.rewardId,
            points: "-$_points",
            status: "PENDING",
            remarks:
                '{"action":"Redemption","date":"$formattedDate","activity": "$_name"}'),
      );
    } catch (e) {
      print('Error getting reward details: $e');
    } finally {
      channel.shutdown();
    }
  }

  Future<void> _checkLoginStatus() async {
    setState(() {
      _isLoading = true;
    });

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

    _getRewardDetails();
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
        child: _isLoading
            ? const Center(child: CircularProgressIndicator())
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    textAlign: TextAlign.start,
                    _name,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).colorScheme.tertiary,
                        ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '$_points points',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '$_availableQty of $_qty available',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                        ),
                  ),
                  const Spacer(flex: 2),
                  Text(
                    _description,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Theme.of(context).colorScheme.onPrimary,
                        fontSize: 20),
                  ),
                  const Spacer(flex: 1),
                  Text(
                    "Kindly visit your nearest redemption counter to redeem your physical vouchers.",
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        color: Theme.of(context).colorScheme.onPrimary,
                        fontSize: 20),
                  ),
                  const Spacer(flex: 10),
                  SizedBox(
                    width: double.infinity,
                    height: 60.0,
                    child: ElevatedButton(
                      onPressed: () => {
                        _redeemReward(),
                      },
                      style: ElevatedButton.styleFrom(
                        elevation: 5,
                        backgroundColor: Theme.of(context).colorScheme.tertiary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        "Redeem",
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Colors.white,
                            ),
                      ),
                    ),
                  ),
                  const Spacer(flex: 3),
                  const SizedBox()
                ],
              ),
      ),
    );
  }
}
