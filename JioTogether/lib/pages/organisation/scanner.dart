import 'dart:convert';

import 'package:built_collection/built_collection.dart';
import 'package:built_value/json_object.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:jio_together/api_client/jiotogether_backend/lib/jiotogether_backend.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/organisation/rewards/redeem_reward.dart';
import 'package:jio_together/services/activity_service.dart';
import 'package:jio_together/services/reward_service.dart';
import 'package:jio_together/services/user_service.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScannerPage extends StatefulWidget {
  final String? activityId;
  final String action;
  final String organisationId;

  const ScannerPage({
    super.key,
    required this.action,
    required this.organisationId,
    this.activityId,
  });

  @override
  _ScannerPageState createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> {
  final MobileScannerController controller = MobileScannerController();
  bool _scanned = false;

  void _registerParticipant(String barcode) async {
    if (_scanned) return; // Prevent multiple registrations

    setState(() {
      _scanned = true;
    });

    /* Update user-activity */
    ActivityService activityService = ActivityService();
    UserService userService = UserService();

    // First we retrieve the corresponding user activity
    try {
      // Find user based on barcode
      ModelsUser user = await userService.findOne(qrHash: barcode);
      bool isVolunteer = false;

      final filterParam = [
        CommonBlock(
          (b) => b
            ..key = "activityId"
            ..operation = "eq"
            ..value = JsonObject(widget.activityId),
        ),
        CommonBlock(
          (b) => b
            ..key = "userId"
            ..operation = "eq"
            ..value = JsonObject(user.objectId),
        ),
      ];

      final query = ActivityQueryUserActivityRequest(
          (b) => b..filterParams = filterParam as ListBuilder<CommonBlock>?);

      final userActivities = await activityService.searchUserActivity(query);

      // If the user activity does not exist (ie not rsvp'ed), we create a new one
      if (userActivities.data != null && userActivities.data!.isEmpty) {
        isVolunteer = false;
        await activityService.createUserActivity(ModelsUserActivity((b) => b
          ..userId = user.objectId
          ..activityId = widget.activityId
          ..status = 3 // NOTE: Default to participant
          ..rating = -1
        ));
      } else {
        // Else we update the existing reserved user activity

        // If the user activity is already registered, we display a dialog to avoid double registration
        final userActivity = userActivities.data!.first;
        if (userActivity.status == 3 || userActivity.status == 4) {
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                title: Text("Register",
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Theme.of(context).colorScheme.onPrimary)),
                content: RichText(
                  text: TextSpan(
                    style: DefaultTextStyle.of(context).style,
                    children: <TextSpan>[
                      TextSpan(
                        text: user.firstName,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.tertiary),
                      ),
                      TextSpan(
                        text: " has already registered for this activity.",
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
        // Else we update the user activity status to registered
        isVolunteer = userActivity.status == 2;

        await activityService.updateUserActivity(
          ActivityUpdateUserActivityRequest(
            (b) => b
              ..objectId = userActivity.objectId
              ..userActivity = ModelsUpdateUserActivity((b) => b
                ..userId = user.objectId
                ..activityId = widget.activityId
                ..rating = userActivity.rating
                ..status = isVolunteer ? 3 : 4).toBuilder(),
          ),
        );
      }

      /* Update user-reward */
      RewardService rewardService = RewardService();

      // Retrieve the activity details for description
      final response = await activityService.searchActivity(
          ActivityQueryActivityRequest(
              (b) => b..objectId = widget.activityId!));

      final activity = response.data!.first;

      // Form remarks
      String action = isVolunteer ? 'Volunteer' : 'Participant';

      final currDate = DateFormat('dd MMM y', 'en_US').format(DateTime.now());
      final activityName =
          jsonDecode(activity.name)['en']; // FIXME: Hardcoded language for now
      
      final remarks =
          '{"action":"$action","date":"$currDate","activity":"$activityName"}';

      // Create a new user reward based on the user activity's inital status
      await rewardService.redeemUserReward(RewardRedeemRewardRequest((b) => b
        ..userId = user.objectId
        ..rewardId = ""
        ..points = isVolunteer ? "+20" : "+10"
        ..status = "CLAIMED"
        ..remarks = remarks
      ));

      await showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: Theme.of(context).colorScheme.secondary,
          content: SizedBox(
            height: 200,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Spacer(flex: 1),
                Image.asset("assets/success.png"),
                const Spacer(flex: 1),
                Text(
                  "Registered Successfully",
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFF00661C),
                      ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              child: const Text("OK"),
              onPressed: () {
                Navigator.of(context).pop();
                Navigator.of(context).pop();
              },
            ),
          ],
        ),
      );
    } catch (e) {
      print('Error registering participant: $e');
    }
  }

  void _redeemReward(String barcode) async {
    if (_scanned) return; // Prevent multiple registrations

    // Find the user based on barcode
    UserService userService = UserService();

    try {
      ModelsUser user = await userService.findOne(qrHash: barcode);
      final userid = user.objectId;
      final name = user.firstName;

      if (mounted && Navigator.canPop(context)) {
        setState(() {
          _scanned = true;
        });
        Navigator.of(context).pushReplacement(
          MaterialPageRoute(
            builder: (context) => RedeemRewardPage(userId: userid!, name: name),
          ),
        );
      }
    } catch (e) {
      print('Error redeeming reward: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    final scanWindow = Rect.fromCenter(
      center: MediaQuery.sizeOf(context).center(Offset.zero),
      width: 200,
      height: 200,
    );

    final shiftedScanWindow = scanWindow.shift(const Offset(0, -180.0));

    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(120),
        child: TopNav(action: "Home"),
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF6F5F8), Color(0xFFD6E7EB)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Center(
              child: MobileScanner(
                fit: BoxFit.cover,
                controller: controller,
                scanWindow: shiftedScanWindow,
                errorBuilder: (context, error, child) {
                  String errorMessage;
                  switch (error.errorCode) {
                    case MobileScannerErrorCode.controllerUninitialized:
                      errorMessage = 'Controller not ready.';
                    case MobileScannerErrorCode.permissionDenied:
                      errorMessage = 'Permission denied';
                    case MobileScannerErrorCode.unsupported:
                      errorMessage = 'Scanning is unsupported on this device';
                    default:
                      errorMessage = 'Generic Error';
                      break;
                  }
                  return Center(
                    child: Text(errorMessage),
                  );
                },
                overlayBuilder: (context, constraints) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 60.0),
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: StreamBuilder(
                        stream: controller.barcodes,
                        builder: (context, snapshot) {
                          final scannedBarcodes = snapshot.data?.barcodes ?? [];

                          if (scannedBarcodes.isEmpty) {
                            return const Text("");
                          }

                          String value = scannedBarcodes.first.displayValue ??
                              'No display value.';

                          if (value.length == 64) {
                            if (mounted) {
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                controller.stop().then((_) {
                                  if (mounted) {
                                    controller.dispose();

                                    if (widget.action == "register") {
                                      _registerParticipant(value);
                                    } else if (widget.action == "redeem") {
                                      _redeemReward(value);
                                    }
                                  }
                                }).catchError((error) {
                                  // Handle any errors during stop/disposal
                                  print(
                                      "Error stopping or disposing controller: $error");
                                });
                              });
                              return const SizedBox.shrink();
                            }
                          }

                          return const Text("");
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
            ValueListenableBuilder(
              valueListenable: controller,
              builder: (context, value, child) {
                if (!value.isInitialized ||
                    !value.isRunning ||
                    value.error != null) {
                  return const SizedBox();
                }

                return CustomPaint(
                  painter: ScannerOverlay(scanWindow: scanWindow),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Future<void> dispose() async {
    super.dispose();
    await controller.dispose();
  }
}

class ScannerOverlay extends CustomPainter {
  const ScannerOverlay({
    required this.scanWindow,
    this.borderRadius = 12.0,
  });

  final Rect scanWindow;
  final double borderRadius;

  @override
  void paint(Canvas canvas, Size size) {
    final shiftedScanWindow = scanWindow.shift(const Offset(0, -180.0));

    // Pass the size to the custom paint widget
    final backgroundPath = Path()..addRect(Rect.largest);

    final cutoutPath = Path()
      ..addRRect(
        RRect.fromRectAndCorners(
          shiftedScanWindow,
          topLeft: Radius.circular(borderRadius),
          topRight: Radius.circular(borderRadius),
          bottomLeft: Radius.circular(borderRadius),
          bottomRight: Radius.circular(borderRadius),
        ),
      );

    final backgroundPaint = Paint()
      ..color = Colors.black.withOpacity(0.5)
      ..style = PaintingStyle.fill
      ..blendMode = BlendMode.dstOut;

    final backgroundWithCutout = Path.combine(
      PathOperation.difference,
      backgroundPath,
      cutoutPath,
    );

    final borderPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.0;

    final borderRect = RRect.fromRectAndCorners(
      shiftedScanWindow,
      topLeft: Radius.circular(borderRadius),
      topRight: Radius.circular(borderRadius),
      bottomLeft: Radius.circular(borderRadius),
      bottomRight: Radius.circular(borderRadius),
    );

    // First, draw the background,
    // with a cutout area that is a bit larger than the scan window.
    // Finally, draw the scan window itself.
    canvas.drawPath(backgroundWithCutout, backgroundPaint);
    canvas.drawRRect(borderRect, borderPaint);
  }

  @override
  bool shouldRepaint(ScannerOverlay oldDelegate) {
    return scanWindow != oldDelegate.scanWindow ||
        borderRadius != oldDelegate.borderRadius;
  }
}
