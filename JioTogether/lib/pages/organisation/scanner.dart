import 'package:flutter/material.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class ScannerPage extends StatefulWidget {
  @override
  _ScannerPageState createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> {
  final MobileScannerController controller = MobileScannerController();

  @override
  Widget build(BuildContext context) {
    final scanWindow = Rect.fromCenter(
      center: MediaQuery.sizeOf(context).center(Offset.zero),
      width: 200,
      height: 200,
    );

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.surface,
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(120),
        child: TopNav(action: "Home"),
      ),
      body: Material(
        child: Stack(
          fit: StackFit.expand,
          children: [
            Center(
              child: MobileScanner(
                fit: BoxFit.cover,
                controller: controller,
                scanWindow: scanWindow,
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
                            return Text("");
                          }

                          String value = scannedBarcodes.first.displayValue ??
                              'No display value.';

                          if (value.length == 64) {
                            Future.microtask(() {
                              controller.stop().then((_) {
                                controller.dispose();
                                if (Navigator.canPop(context)) {
                                  Navigator.of(context).pop();
                                }
                              });
                            });
                          }

                          print(value);

                          return Text("");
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
