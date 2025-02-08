import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_translate/flutter_translate.dart';
import 'package:grpc/grpc.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/services-old/grpc/user/user.pb.dart';
import 'package:jio_together/services-old/user_service.dart';
import 'package:jio_together/utils/helper.dart';

class ViewQRPage extends StatefulWidget {
  const ViewQRPage({super.key});

  @override
  State<ViewQRPage> createState() {
    return _ViewQRPageState();
  }
}

class _ViewQRPageState extends State<ViewQRPage> {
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              textAlign: TextAlign.start,
              translate("myqr.title"),
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.tertiary,
                  ),
            ),
            const Spacer(
              flex: 1,
            ),
            Text(translate("myqr.message"),
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onPrimary,
                    )),
            const Spacer(
              flex: 1,
            ),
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
                            scale: 0.9,
                          ),
                        ),
            ),
            const Spacer(flex: 5),
          ],
        ),
      ),
    );
  }
}
