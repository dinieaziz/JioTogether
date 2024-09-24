import 'dart:convert';

import 'package:grpc/grpc.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/services/broadcast_service.dart';
import 'package:jio_together/services/grpc/user/user.pbgrpc.dart';
import 'package:jio_together/utils/helper.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:jio_together/components/text_input.dart';
import 'package:jio_together/pages/organisation/activity/manage_activity.dart'
    as manage_activity;

class BroadcastActivityPage extends StatefulWidget {
  final manage_activity.Activity activity;
  const BroadcastActivityPage({super.key, required this.activity});

  @override
  State<BroadcastActivityPage> createState() {
    return _BroadcastActivityPageState();
  }
}

class _BroadcastActivityPageState extends State<BroadcastActivityPage> {
  final _formKey = GlobalKey<FormState>();

  // TextEditingControllers for each field
  final TextEditingController _senderController = TextEditingController();
  final TextEditingController _recipientController = TextEditingController();
  final TextEditingController _subjectController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();

  bool _sendToAll = true;

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  // Function to convert image to base64
  Future<void> _handleBroadcast() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    // Send the broadcast
    final response = await BroadcastService().sendBroadcast(
      _senderController.text,
      _recipientController.text,
      _subjectController.text,
      _messageController.text,
      _sendToAll,
    );

    if (response!["status"] = true) {
      // Show a success dialog
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(
              "Broadcast Sent",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
            ),
            content: Text(
              "Your broadcast has been sent successfully!",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onPrimary,
                    fontSize: 18,
                  ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child: const Text("OK"),
              ),
            ],
          );
        },
      );
    } else {
      // Show an error dialog
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text(
              "Failed to send broadcast",
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.onPrimary,
                  ),
            ),
            content: Text(
              "There was an error sending the broadcast. Please try again later.",
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: Theme.of(context).colorScheme.onPrimary,
                    fontSize: 18,
                  ),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  Navigator.pop(context);
                },
                child: const Text("OK"),
              ),
            ],
          );
        },
      );
    }
  }

  Future<void> _checkLoginStatus() async {
    String? userId = await getUserId();

    if (userId != null) {
      ClientChannel userChannel = await createUserChannel();
      UserServiceClient userClient = UserServiceClient(userChannel);
      try {
        // Make a gRPC call to get the user details
        final user =
            await userClient.findOneUser(FindUserRequest(userid: userId));

        final englishName = jsonDecode(widget.activity.name)['en'];

        setState(() {
          _senderController.text = user.firstname;
          _subjectController.text = "Activity: $englishName";
          _messageController.text =
              "Hello from ${user.firstname}!\n\nWe are excited to announce our upcoming activtiy: $englishName\n\n${jsonDecode(widget.activity.description)['en']}\nDate: ${widget.activity.startDate}\nTime: ${widget.activity.startTime}\n\nWe hope to see you there!";
        });
      } catch (e) {
        print('Failed to get user details');
      }
    } else {
      // Navigate to the LoginPage if not logged in
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
        (Route<dynamic> route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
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
                "Broadcast activity - ${jsonDecode(widget.activity.name)['en']}",
                textAlign: TextAlign.start,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              Text(
                "You can broadcast your activity to the community!",
                textAlign: TextAlign.start,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
              ),
              const SizedBox(height: 36),
              Expanded(
                child: SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    autovalidateMode: AutovalidateMode.disabled,
                    child: Column(
                      children: [
                        // Sender
                        TextInput(
                          textInputAction: TextInputAction.next,
                          keyboardType: TextInputType.emailAddress,
                          controller: _senderController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Please enter the sender's email address";
                            }
                            return null;
                          },
                          hintText: '*Sender',
                        ),
                        const SizedBox(height: 8),

                        // Recipient
                        TextInput(
                          textInputAction: TextInputAction.next,
                          keyboardType: TextInputType.emailAddress,
                          enabled: _sendToAll == false,
                          padding: const EdgeInsets.only(bottom: 0),
                          controller: _recipientController,
                          validator: (value) {
                            if ((value == null || value.isEmpty) &&
                                _sendToAll == false) {
                              return "Please enter a recipient's email address";
                            }
                            return null;
                          },
                          hintText: '*Recipient',
                        ),
                        CheckboxListTile(
                          title: Text(
                            'Broadcast',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                          ),
                          value: _sendToAll,
                          onChanged: (newValue) {
                            setState(() {
                              _recipientController.text = "";
                              _sendToAll = newValue!;
                            });
                          },
                          controlAffinity: ListTileControlAffinity
                              .leading, //  <-- leading Checkbox
                        ),

                        const SizedBox(height: 8),
                        // Subject
                        TextInput(
                          controller: _subjectController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Please enter the subject";
                            }
                            return null;
                          },
                          hintText: '*Subject',
                        ),
                        const SizedBox(height: 8),
                        // Body
                        TextInput(
                          controller: _messageController,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return "Please enter a message";
                            }
                            return null;
                          },
                          hintText: '*Message',
                          maxLength: 20000,
                          maxLines: 10,
                          hideCounterText: false,
                        ),
                        const SizedBox(height: 8),

                        // Submit Button
                        Padding(
                          padding: const EdgeInsets.only(bottom: 38.0),
                          child: SizedBox(
                            width: double.infinity,
                            height: 50.0,
                            child: ElevatedButton(
                              onPressed: _handleBroadcast,
                              style: ElevatedButton.styleFrom(
                                elevation: 5,
                                backgroundColor: Theme.of(context).primaryColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Text(
                                "Send",
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 48),
                      ],
                    ),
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
