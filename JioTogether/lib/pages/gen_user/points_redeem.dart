import 'package:flutter_translate/flutter_translate.dart';
import 'package:grpc/grpc.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/services/reward_service.dart';
import 'package:jio_together/utils/helper.dart';
import 'package:jio_together/services/grpc/reward/index.dart';

import 'dart:math' as math;

class RedemptionPage extends StatefulWidget {
  final String rewardId;
  final int availablePoints;

  const RedemptionPage(
      {super.key, required this.rewardId, required this.availablePoints});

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
  int _maximumRedeemable = 0;

  bool _isLoading = true;
  bool _isRedeeming = false;

  final _amountController = TextEditingController();
  bool _addButtonDisabled = true;
  bool _subtractButtonDisabled = false;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();

    _amountController.addListener(() {
      _validateNumberInput();
      setState(() {
        _subtractButtonDisabled =
            (int.tryParse(_amountController.text) ?? 0) <= 1;
        _addButtonDisabled =
            (int.tryParse(_amountController.text) ?? 0) >= _maximumRedeemable;
      });
    });
  }

  void _validateNumberInput() {
    String input = _amountController.text;
    int? value = int.tryParse(input);

    if (value == null || value < 1 || value > _maximumRedeemable) {
      _errorText = 'Please enter a number between 1 and $_maximumRedeemable';
    } else {
      _errorText = null;
    }
  }

  Future<void> _getRewardDetails() async {
    ClientChannel channel = await createRewardChannel();

    final rewardService = RewardService(channel);

    try {
      final rewardDetails = await rewardService.findOneReward(
        widget.rewardId,
      );

      if (mounted) {
        setState(() {
          _name = rewardDetails.name;
          _description = rewardDetails.description;
          _qty = rewardDetails.quantity.toString();
          _availableQty = rewardDetails.availableQuantity.toString();
          _points = int.parse(rewardDetails.points);
          _maximumRedeemable = math.min(widget.availablePoints ~/ _points.abs(),
              rewardDetails.availableQuantity);
          _amountController.text = '1';

          _subtractButtonDisabled = _maximumRedeemable <= 1;
          _addButtonDisabled =
              int.parse(_amountController.text) >= _maximumRedeemable;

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
    if (mounted) {
      setState(() {
        _isRedeeming = true;
      });
    }
    ClientChannel channel = await createRewardChannel();

    final rewardService = RewardService(channel);

    final numberOfRedemptions = int.parse(_amountController.text);

    try {
      String? userId = await getUserId();

      // Get the current date
      DateTime now = DateTime.now();
      DateFormat formatter = DateFormat('dd MMM y', 'en_US');
      String formattedDate = formatter.format(now);

      final request = RedeemRequest(
          userid: userId,
          rewardid: widget.rewardId,
          points: "$_points",
          status: "PENDING",
          remarks:
              '{"action":"Redemption","date":"$formattedDate","activity": "$_name"}');
      for (int i = 0; i < numberOfRedemptions; i++) {
        await rewardService.redeemReward(request);
      }

      if (mounted) {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text(translate("redeem.dialogs.success.title"),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onPrimary)),
              content: Text(
                translate("redeem.dialogs.success.message"),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onPrimary),
              ),
              actions: <Widget>[
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                    Navigator.pop(context, "redeemed");
                  },
                  child: Text(translate("button.continue"),
                      style: const TextStyle(fontWeight: FontWeight.w500)),
                ),
              ],
            );
          },
        );
      }
    } catch (e) {
      if (mounted) {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text(translate("redeem.dialogs.error.title"),
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.onPrimary)),
              content: Text(
                translate("redeem.dialogs.error.title"),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onPrimary),
              ),
              actions: <Widget>[
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text(translate("button.continue"),
                      style: const TextStyle(fontWeight: FontWeight.w500)),
                ),
              ],
            );
          },
        );
      }
    } finally {
      setState(() {
        _isRedeeming = false;
      });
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
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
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
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              textAlign: TextAlign.start,
                              _name,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color:
                                        Theme.of(context).colorScheme.tertiary,
                                  ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '$_points ${translate("redeem.points")}',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16,
                                  ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              '$_availableQty ${translate("redeem.of")} $_qty ${translate("redeem.available")}',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16,
                                  ),
                            ),
                            const SizedBox(height: 28),
                            Text(
                              _description,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onPrimary,
                                      fontSize: 20),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              translate("redeem.message"),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onPrimary,
                                      fontSize: 20),
                            ),
                            const SizedBox(height: 28),
                            Text(
                              translate("redeem.redeem"),
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    decoration: TextDecoration.underline,
                                    color:
                                        Theme.of(context).colorScheme.onPrimary,
                                  ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                IconButton(
                                  padding: const EdgeInsets.all(12),
                                  onPressed: _subtractButtonDisabled
                                      ? null
                                      : () {
                                          _amountController.text = (int.parse(
                                                      _amountController.text) -
                                                  1)
                                              .toString();
                                        },
                                  icon: const Icon(Icons.remove),
                                ),
                                SizedBox(
                                  width: 80,
                                  child: TextField(
                                    controller: _amountController,
                                    decoration: InputDecoration(
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                              horizontal: 12.0, vertical: 8.0),
                                    ),
                                    keyboardType: TextInputType.number,
                                  ),
                                ),
                                IconButton(
                                  onPressed: _addButtonDisabled
                                      ? null
                                      : () {
                                          _amountController.text = (int.parse(
                                                      _amountController.text) +
                                                  1)
                                              .toString();
                                        },
                                  padding: const EdgeInsets.all(12),
                                  icon: const Icon(Icons.add),
                                ),
                                const Spacer(),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    elevation: 5,
                                    backgroundColor:
                                        Theme.of(context).colorScheme.tertiary,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  onPressed: _addButtonDisabled
                                      ? null
                                      : () {
                                          _amountController.text =
                                              _maximumRedeemable.toString();
                                        },
                                  child: Text(
                                    translate("redeem.max"),
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(color: Colors.white),
                                  ),
                                ),
                              ],
                            ),
                            Text(
                              _errorText ?? '',
                              style: const TextStyle(
                                  color: Colors.red, fontSize: 14),
                            ),
                            const SizedBox(height: 6),
                            SizedBox(
                              width: double.infinity,
                              height: 60.0,
                              child: ElevatedButton(
                                onPressed: _errorText == null
                                    ? (_isRedeeming ? null : _redeemReward)
                                    : null,
                                style: ElevatedButton.styleFrom(
                                  elevation: 5,
                                  backgroundColor:
                                      Theme.of(context).colorScheme.tertiary,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: _isRedeeming
                                    ? const Center(
                                        child: CircularProgressIndicator(
                                            color: Colors.white),
                                      )
                                    : Text(
                                        translate("redeem.redeem"),
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                              color: Colors.white,
                                            ),
                                      ),
                              ),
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
