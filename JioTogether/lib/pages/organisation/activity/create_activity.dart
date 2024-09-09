import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/utils/check_login.dart';
import 'package:jio_together/services/activity_service.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:jio_together/components/text_input.dart';
import 'package:jio_together/pages/organisation/activity/manage_activity.dart'
    as manage_activity;
import 'package:jio_together/services/grpc/activity/activity.pb.dart'
    as grpc_activity;

class CreateActivityPage extends StatefulWidget {
  const CreateActivityPage({super.key});

  @override
  State<CreateActivityPage> createState() {
    return _CreateActivityPageState();
  }
}

class _CreateActivityPageState extends State<CreateActivityPage> {
  final _formKey = GlobalKey<FormState>();

  // TextEditingControllers for each field
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _noParticipantsController =
      TextEditingController();
  final TextEditingController _noVolunteersController = TextEditingController();
  final TextEditingController _startDateController = TextEditingController();
  final TextEditingController _endDateController = TextEditingController();
  final TextEditingController _startTimeController = TextEditingController();
  final TextEditingController _endTimeController = TextEditingController();
  final TextEditingController _locationNameController = TextEditingController();
  final TextEditingController _locationLine1Controller =
      TextEditingController();
  final TextEditingController _locationLine2Controller =
      TextEditingController();
  final TextEditingController _locationPostalController =
      TextEditingController();

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _handleCreateActivity() async {
    final activityService = ActivityService();

  if (_formKey.currentState!.validate()) {
    // Create a new Activity instance from form input
    final newActivity = grpc_activity.Activity(
      organiserid: '9900291',
      name: _nameController.text,
      description: _descriptionController.text,
      noparticipants: int.parse(_noParticipantsController.text),
      novolunteers: int.parse(_noVolunteersController.text),
      startdate: _startDateController.text,
      enddate: _endDateController.text,
      locationname: _locationNameController.text,
      locationline1: _locationLine1Controller.text,
      locationline2: _locationLine2Controller.text,
      locationpostal: _locationPostalController.text,
      media: [],  
      tags: ['tag1', 'tag2'],  
    );
    if (_formKey.currentState!.validate()) {
      // Create a new Activity instance from form input
      final newActivity = grpc_activity.Activity(
        organiserid: '123435676',
        name: _nameController.text,
        description: _descriptionController.text,
        noparticipants: int.parse(_noParticipantsController.text),
        novolunteers: int.parse(_noVolunteersController.text),
        startdate: _startDateController.text,
        enddate: _endDateController.text,
        locationname: _locationNameController.text,
        locationline1: _locationLine1Controller.text,
        locationline2: _locationLine2Controller.text,
        locationpostal: _locationPostalController.text,
        media: [],
        tags: ['tag1', 'tag2'],
      );

      print(_nameController.text);
      print(_descriptionController.text);
      print(_noParticipantsController.text);
      print(_noVolunteersController.text);
      print(_startDateController.text);
      print(_endDateController.text);
      print(_startTimeController.text);
      print(_endTimeController.text);
      print(_locationNameController.text);
      print(_locationLine1Controller.text);
      print(_locationLine2Controller.text);
      print(_locationPostalController.text);

    try {
      print("Calling Activity Service");
      print(newActivity);
      // Call the activity creation service
      final createdActivity = await activityService.createActivity(newActivity);
      print('Created activity: $createdActivity');
      try {
        // Call the activity creation service
        final createdActivity =
            await activityService.createActivity(newActivity);
        print('Created activity: $createdActivity');

        // Redirect to the next page (e.g., ManageActivityPage)
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
              builder: (context) => const manage_activity.ManageActivityPage()),
          (Route<dynamic> route) => false,
        );
      } catch (e) {
        // Handle any errors during activity creation
        print('Error creating activity: $e');
      }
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
    }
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Create New Activity",
              textAlign: TextAlign.start,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            const SizedBox(height: 36),
            Expanded(
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.disabled,
                  child: Column(
                    children: [
                      // Activity Name
                      TextInput(
                        controller: _nameController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter the name of the activity';
                          }
                          return null;
                        },
                        hintText: '*Activity Name',
                      ),
                      const SizedBox(height: 16),

                      // Description
                      TextInput(
                        controller: _descriptionController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter a description';
                          }
                          return null;
                        },
                        hintText: '*Description',
                        maxLength: 120,
                        maxLines: 3,
                      ),
                      const SizedBox(height: 16),

                      // Number of Participants
                      Row(
                        children: [
                          Expanded(
                            child: TextInput(
                              controller: _noParticipantsController,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter the number of participants';
                                }
                                return null;
                              },
                              hintText: '*Participants',
                              keyboardType: TextInputType.number,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: TextInput(
                              controller: _noVolunteersController,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter the number of volunteers';
                                }
                                return null;
                              },
                              hintText: '*Volunteers',
                              keyboardType: TextInputType.number,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Dates Row
                      Row(
                        children: [
                          Expanded(
                            child: TextInput(
                              controller: _startDateController,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter the start date';
                                }
                                return null;
                              },
                              hintText: '*Start Date (DD-MM-YYYY)',
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: TextInput(
                              controller: _endDateController,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter the end date';
                                }
                                return null;
                              },
                              hintText: '*End Date (DD-MM-YYYY)',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Time Row
                      Row(
                        children: [
                          Expanded(
                            child: TextInput(
                              controller: _startTimeController,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter the start time';
                                }
                                return null;
                              },
                              hintText: '*Start Time (HH:MM)',
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: TextInput(
                              controller: _endTimeController,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Please enter the end time';
                                }
                                return null;
                              },
                              hintText: '*End Time (HH:MM)',
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),

                      // Location Name and Address
                      TextInput(
                        controller: _locationNameController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter the location name';
                          }
                          return null;
                        },
                        hintText: '*Location Name',
                      ),
                      const SizedBox(height: 16),
                      TextInput(
                        controller: _locationLine1Controller,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter the address line 1';
                          }
                          return null;
                        },
                        hintText: '*Address Line 1',
                      ),
                      const SizedBox(height: 16),
                      TextInput(
                        controller: _locationLine2Controller,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter the address line 2';
                          }
                          return null;
                        },
                        hintText: '*Address Line 2',
                      ),
                      const SizedBox(height: 16),
                      TextInput(
                        controller: _locationPostalController,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter the postal code';
                          }
                          return null;
                        },
                        hintText: '*Postal Code',
                        keyboardType: TextInputType.number,
                      ),
                      const SizedBox(height: 64),

                      // Submit Button
                      Padding(
                        padding: const EdgeInsets.only(bottom: 12.0),
                        child: SizedBox(
                          width: double.infinity,
                          height: 50.0,
                          child: ElevatedButton(
                            onPressed: _handleCreateActivity,
                            style: ElevatedButton.styleFrom(
                              elevation: 5,
                              backgroundColor: Theme.of(context).primaryColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              "Create",
                              style: Theme.of(context).textTheme.bodyMedium,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
