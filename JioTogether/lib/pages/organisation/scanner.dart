import 'package:flutter/material.dart';
import 'package:grpc/grpc.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/organisation/rewards/redeem_reward.dart';
import 'package:jio_together/services/activity_service.dart';
import 'package:jio_together/services/grpc/activity/activity.pbgrpc.dart';
import 'package:jio_together/utils/check_login.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScannerPage extends StatefulWidget {
  final String? activityId;
  final String action;
  final String organisationId;

  const ScannerPage(
      {super.key,
      required this.action,
      required this.organisationId,
      this.activityId});

  @override
  _ScannerPageState createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> {
  final MobileScannerController controller = MobileScannerController();
  bool _registerSuccess = false;
  bool _scanned = false;

  void _registerParticipant(String barcode) async {
    if (_scanned) return; // Prevent multiple registrations

    setState(() {
      _scanned = true;
    });

    /* Update user-activity */
    ClientChannel channel = await createActivityChannel();
    ActivityService activityService = ActivityService(channel);

    // First we retrieve the corresponding user activity
    ProtoUserActivity? userActivity;
    // ProtoUserActivity userActivity = await activityService.findOneUserActivity();

    // If the user activity does not exist, we create a new one
    if (userActivity == null) {
      await activityService.createUserActivity(UserActivity(
        userid: barcode,
        activityid: widget.activityId,
        status: 3,
        rating: -1,
      ));
    } else {
      // Else we update the existing user activity
      await activityService.updateUserActivity(UpdateOneUserActivity(
        id: userActivity.id,
        status: 3,
      ));
    }

    /* Update user-reward */
    // RewardService rewardService = RewardService();

    // Retrieve the activity details for description
    // ProtoActivity activity = await activityService.findOneActivity(widget.activityId!);

    // Create a new user reward based on the user activity's inital status
    // await rewardService.createUserReward(UserReward(
    //   userid: barcode,
    //   points: userActivity.status == 2 ? 20 : 10,
    //   status: 0,
    //   remarks: "${activity.name} - ${DateFormat('dd-MM-yyyy').format(now)} (${userActivity.status == 2 ? 'Volunteered' : 'Attended'})",
    // ));

    setState(() {
      _registerSuccess = true;
    });

    Future.delayed(const Duration(milliseconds: 1300), () {
      if (mounted && Navigator.canPop(context)) {
        Navigator.of(context).pop();
      }
    });
  }

  void _redeemReward(String barcode) async {
    if (_scanned) return; // Prevent multiple registrations

    if (mounted && Navigator.canPop(context)) {
      setState(() {
        _scanned = true;
      });
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (context) => RedeemRewardPage(userId: barcode),
        ),
      );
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
                            final scannedBarcodes =
                                snapshot.data?.barcodes ?? [];

                            if (scannedBarcodes.isEmpty) {
                              return const Text("");
                            }

                            String value = scannedBarcodes.first.displayValue ??
                                'No display value.';

                            if (value.length == 9) {
                              if (mounted) {
                                WidgetsBinding.instance
                                    .addPostFrameCallback((_) {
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
                          }),
                    ),
                  );
                },
              ),
            ),
            AnimatedOpacity(
              opacity: _registerSuccess ? 1.0 : 0.0, // Fade-in condition
              duration: const Duration(milliseconds: 500),
              child: Center(
                child: Container(
                  height: 200,
                  width: 200,
                  decoration: const BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.all(Radius.circular(12.0)),
                  ),
                  child: Image.asset(
                    'assets/register_success.png',
                    fit: BoxFit.cover,
                  ),
                ),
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
