import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:grpc/grpc.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/services/grpc/user/user.pb.dart';
import 'package:jio_together/services/user_service.dart';
import 'package:jio_together/utils/helper.dart';

class PointsInfoPage extends StatefulWidget {
  const PointsInfoPage({super.key});

  @override
  State<PointsInfoPage> createState() {
    return _PointsInfoPageState();
  }
}

class _PointsInfoPageState extends State<PointsInfoPage> {
  bool _isLoading = true;
  Uint8List? _qrCode;

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _retrieveQRCode() async {
    ClientChannel userChannel = await createUserChannel();

    UserService userService = UserService(userChannel);

    try {
      // Create the request
      final ProtoUser user =
          await userService.findOneUser(id: await getUserId());

      // Call the RPC method
      final response =
          await userService.getQRCode(QRFileRequest(qrfile: user.qrfile));

      // Return the file bytes
      Uint8List qrCode = Uint8List.fromList(response.file);

      if (mounted) {
        setState(() {
          _qrCode = qrCode;
        });
      }
    } catch (e) {
      print("Error retrieving QR code: $e");
    } finally {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
      await userChannel.shutdown();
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

    await _retrieveQRCode();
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
        padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 0.0),
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      textAlign: TextAlign.start,
                      "Points Reward System",
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                            color: Theme.of(context).colorScheme.tertiary,
                          ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "You can earn points by:",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.onPrimary,
                            fontStyle: FontStyle.italic,
                          ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '1.',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                                color: Theme.of(context).colorScheme.onPrimary,
                                fontSize: 16,
                              ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                            child: Text(
                          "Attending an activity, and getting the organiser to scan your QR code (10 points)",
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                                color: Theme.of(context).colorScheme.onPrimary,
                                fontSize: 16,
                              ),
                        ))
                      ],
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '2.',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                                color: Theme.of(context).colorScheme.onPrimary,
                                fontSize: 16,
                              ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                            child: Text(
                          "Volunteering for an activity, and getting the organiser to scan your QR code (20 points)",
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                                color: Theme.of(context).colorScheme.onPrimary,
                                fontSize: 16,
                              ),
                        ))
                      ],
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '3.',
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                                color: Theme.of(context).colorScheme.onPrimary,
                                fontSize: 16,
                              ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            "Leaving a rating for activities you have participated in (5 points)",
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color:
                                      Theme.of(context).colorScheme.onPrimary,
                                  fontSize: 16,
                                ),
                          ),
                        )
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Your QR Code: ",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.onPrimary,
                            fontSize: 16,
                          ),
                    ),
                    const SizedBox(height: 16),
                    Center(
                      child: _isLoading
                          ? const CircularProgressIndicator()
                          : _qrCode == null
                              ? Text("Error loading QR code",
                                  style: Theme.of(context).textTheme.bodyLarge)
                              : Container(
                                  decoration: BoxDecoration(boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.4),
                                      blurRadius: 20,
                                      spreadRadius: 2,
                                    )
                                  ]),
                                  child: Image.memory(
                                    _qrCode!,
                                    scale: 1.3,
                                  ),
                                ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "(You can find your QR Code at the Home and Profile page too!)",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.onPrimary,
                            fontSize: 16,
                          ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      "Use these points to redeem rewards and discounts!",
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: Theme.of(context).colorScheme.tertiary,
                            fontSize: 16,
                          ),
                    ),
                    const SizedBox(height: 16),
                    const SizedBox(
                      height: 18,
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
