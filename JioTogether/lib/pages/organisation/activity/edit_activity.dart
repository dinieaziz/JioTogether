import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:built_collection/src/list.dart';
import 'package:built_value/json_object.dart';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:jio_together/api_client/jiotogether_backend/lib/jiotogether_backend.dart';
import 'package:jio_together/components/text_input.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/camera.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/pages/organisation/activity/broadcast.dart';
import 'package:jio_together/pages/organisation/activity/manage_activity.dart';
import 'package:jio_together/services/activity_service.dart';
import 'package:jio_together/services/user_service.dart';
import 'package:jio_together/utils/helper.dart';

class EditActivityPage extends StatefulWidget {
  final Activity activity;
  final List<String> tags;

  const EditActivityPage(
      {super.key, required this.activity, required this.tags});

  @override
  State<EditActivityPage> createState() {
    return _EditActivityPageState();
  }
}

class _EditActivityPageState extends State<EditActivityPage> {
  final _formKey = GlobalKey<FormState>();
  String? _userId;

  // TextEditingControllers for each field
  late Map<String, TextEditingController> _nameControllers;
  late Map<String, TextEditingController> _descriptionControllers;
  late TextEditingController _noParticipantsController;
  late TextEditingController _noVolunteersController;
  late TextEditingController _startDateController;
  late TextEditingController _endDateController;
  late TextEditingController _startTimeController;
  late TextEditingController _endTimeController;
  late TextEditingController _locationNameController;
  late TextEditingController _locationLine1Controller;
  late TextEditingController _locationLine2Controller;
  late TextEditingController _locationPostalController;
  late TextEditingController _tagController;

  late List<String> _tags;

  String _currentTab = 'edit';

  List<Map<String, String>> _participants = [];
  List<Map<String, String>> _volunteers = [];

  @override
  void initState() {
    super.initState();
    _nameControllers = {
      'en': TextEditingController(text: jsonDecode(widget.activity.name)['en']),
      'zh': TextEditingController(
          text: jsonDecode(widget.activity.name)['zh']), // Deprecated
      'id': TextEditingController(
          text: jsonDecode(widget.activity.name)['id']), // Deprecated
      'hi': TextEditingController(
          text: jsonDecode(widget.activity.name)['hi']), // Deprecated
    };

    _descriptionControllers = {
      'en': TextEditingController(
          text: jsonDecode(widget.activity.description)['en']),
      'zh': TextEditingController(
          text: jsonDecode(widget.activity.description)['zh']), // Deprecated
      'id': TextEditingController(
          text: jsonDecode(widget.activity.description)['id']), // Deprecated
      'hi': TextEditingController(
          text: jsonDecode(widget.activity.description)['hi']), // Deprecated
    };

    _noParticipantsController =
        TextEditingController(text: widget.activity.noParticipant.toString());
    _noVolunteersController =
        TextEditingController(text: widget.activity.noVolunteers.toString());
    _startDateController =
        TextEditingController(text: widget.activity.startDate);
    _endDateController = TextEditingController(text: widget.activity.endDate);
    _startTimeController =
        TextEditingController(text: widget.activity.startTime);
    _endTimeController = TextEditingController(text: widget.activity.endTime);
    _locationNameController =
        TextEditingController(text: widget.activity.locationName);
    _locationLine1Controller =
        TextEditingController(text: widget.activity.locationLine1);
    _locationLine2Controller =
        TextEditingController(text: widget.activity.locationLine2);
    _locationPostalController =
        TextEditingController(text: widget.activity.locationPostal);
    _tagController = TextEditingController();

    _tags = widget.tags;

    _checkLoginStatus();
  }

  // Define a list to hold selected images & Tags
  List<XFile> _media = [];

  //Media Upload Function
  // Function to pick images
  Future<void> _pickImages() async {
    final ImagePicker picker = ImagePicker();
    final List<XFile>? selectedImages = await picker.pickMultiImage();

    if (selectedImages != null) {
      setState(() {
        _media.addAll(selectedImages);
      });
    }
  }

  // Function to convert image to base64
  Future<String> _encodeImageToBase64(File image) async {
    Uint8List imageBytes = await image.readAsBytes();
    return base64Encode(imageBytes);
  }

  // Function to build media section
  Widget _buildMediaSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          children: _media.map((image) {
            return Stack(
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Image.file(
                    File(image.path),
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  right: 0,
                  top: 0,
                  child: IconButton(
                    icon: const Icon(Icons.remove_circle, color: Colors.red),
                    onPressed: () {
                      setState(() {
                        _media.remove(image);
                      });
                    },
                  ),
                ),
              ],
            );
          }).toList(),
        ),
        ElevatedButton(
          onPressed: _pickImages,
          child: const Text(
            'Upload Images',
            style: TextStyle(fontSize: 16, color: Color(0xFFFF3F25)),
          ),
        ),
      ],
    );
  }

// Function to add a tag
  void _addTag() {
    if (_tagController.text.trim().isNotEmpty) {
      setState(() {
        _tags.add(_tagController.text.trim());
        _tagController.clear();
      });
    }
  }

  // Function to build tags section
  Widget _buildTagsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Tags:',
          style: TextStyle(color: Colors.black, fontSize: 16),
        ),
        const SizedBox(height: 8),
        // Display existing tags
        Wrap(
          spacing: 8.0,
          children: _tags.map((tag) {
            return Chip(
              label:
                  Text(tag, style: const TextStyle(color: Color(0xFFFF3F25))),
              backgroundColor: Colors.transparent, // No background color
              shape: const StadiumBorder(
                side: BorderSide(color: Color(0xFFFF3F25)),
              ),
              deleteIconColor: const Color(0xFFFF3F25),
              onDeleted: () {
                setState(() {
                  _tags.remove(tag);
                });
              },
            );
          }).toList(),
        ),
        const SizedBox(height: 16),
        // Input field to add a tag
        Row(
          children: [
            Expanded(
              child: TextFormField(
                controller: _tagController,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.primary,
                    ),
                decoration: InputDecoration(
                  hintText: 'Add a tag',
                  hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey), // Match hint text size and color
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: const BorderSide(
                      width: 0,
                      style: BorderStyle.none,
                    ),
                  ),
                  contentPadding: const EdgeInsets.symmetric(
                      vertical: 12.0, horizontal: 16.0), // Match padding
                ),
                onFieldSubmitted: (value) {
                  _addTag();
                },
              ),
            ),
            IconButton(
              icon: const Icon(Icons.add),
              color: Color(0xFFFF3F25),
              onPressed: _addTag,
            ),
          ],
        ),
      ],
    );
  }

  // get duration time
  String computeDuration(
      String startDate, String startTime, String endDate, String endTime) {
    try {
      final startDateTimeString = '$startDate $startTime';
      final endDateTimeString = '$endDate $endTime';
      final dateTimeFormat = DateFormat('dd-MM-yyyy HH:mm');

      final startDateTime = dateTimeFormat.parse(startDateTimeString);
      final endDateTime = dateTimeFormat.parse(endDateTimeString);

      // Calc duration
      final duration = endDateTime.difference(startDateTime);
      final hours = duration.inHours;
      final minutes = duration.inMinutes % 60;

      // Return a formatted duration string
      return '${hours}h ${minutes}m';
    } catch (e) {
      print('Error computing duration: $e');
      return 'Invalid duration';
    }
  }

  Future<void> _handleEditActivity() async {
    if (_userId == null) {
      print('User ID is null');
      return;
    }

    ActivityService activityService = ActivityService();

    if (_formKey.currentState!.validate()) {
      // Convert images to base64
      List<List<int>> mediaBytes = [];

      for (var image in _media) {
        File imageFile = File(image.path);
        try {
          List<int> imageBytes = await imageFile.readAsBytes();
          mediaBytes.add(imageBytes);
        } catch (e) {
          print('Error encoding image: $e');
        }
      }
      // Extract date and time values to compute duration
      final startDate = _startDateController.text;
      final startTime = _startTimeController.text;
      final endDate = _endDateController.text;
      final endTime = _endTimeController.text;

      // Compute duration
      final duration = computeDuration(startDate, startTime, endDate, endTime);

      // Create a new Activity instance from form input
      // Form the name json
      Map<String, String> name = {};
      _nameControllers.forEach((key, value) {
        name[key] = value.text;
      });

      // Stringify the name json
      final nameJson = jsonEncode(name);

      // Form description json
      Map<String, String> description = {};
      _descriptionControllers.forEach((key, value) {
        description[key] = value.text;
      });

      // Stringify the description json
      final descriptionJson = jsonEncode(description);

      ModelsUpdateActivity newActivity = ModelsUpdateActivity((b) => b
        ..name = nameJson
        ..description = descriptionJson
        ..noParticipants = int.parse(_noParticipantsController.text)
        ..noVolunteers = int.parse(_noVolunteersController.text)
        ..startDate = _startDateController.text
        ..endDate = _endDateController.text
        ..startTime = _startTimeController.text
        ..endTime = _endTimeController.text
        ..duration = duration
        ..locationName = _locationNameController.text
        ..locationLine1 = _locationLine1Controller.text
        ..locationLine2 = _locationLine2Controller.text
        ..locationPostal = _locationPostalController.text
        ..tags = _tags as ListBuilder<String>);



      try {
        // Call the activity update service
        final response = activityService.editActivity(
          ActivityUpdateActivityRequest((b) => b
            ..activity = newActivity.toBuilder()
            ..objectId = widget.activity.id),
        );
        print('Updated activity: $response');

        // Redirect to the next page (e.g., ManageActivityPage)
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const ManageActivityPage()),
          (Route<dynamic> route) => false,
        );
      } catch (e, stackTrace) {
        // Handle any errors during activity creation
        print('Error creating activity: $e');
        print('Stack trace: $stackTrace');
      }
    }
  }

  Future<void> _getParticipants() async {
    ActivityService activityService = ActivityService();
    UserService userService = UserService();

    List<Map<String, String>> participants = [];
    List<Map<String, String>> volunteers = [];

    try {
      final filterParam = [
        CommonBlock((b) => b
          ..key = "activityId"
          ..operation = "eq"
          ..value = JsonObject(widget.activity.id))
      ];

      final query = ActivityQueryUserActivityRequest(
          (b) => b..filterParams = filterParam as ListBuilder<CommonBlock>?);

      final userActivities = await activityService.searchUserActivity(query);

      for (ModelsUserActivity userActivity in userActivities.data ?? []) {
        final displayStatus =
            userActivity.status == 1 || userActivity.status == 2
                ? 'Not registered'
                : 'Registered';

        final user = await userService.findOne(
          userId: userActivity.userId,
        );
        if (userActivity.status == 2) {
          volunteers.add({user.firstName: displayStatus});
        } else if (userActivity.status == 1) {
          participants.add({user.firstName: displayStatus});
        }
      }

      setState(() {
        _participants = participants;
        _volunteers = volunteers;
      });
    } catch (e, stackTrace) {
      print('Error getting participants: $e');
      print('Stack trace: $stackTrace');
    }
  }

  Future<void> _checkLoginStatus() async {
    String? userId = await getUserId();

    if (userId != null) {
      // Store the retrieved `userid` in the state
      setState(() {
        _userId = userId;
      });
    } else {
      // Navigate to the LoginPage if not logged in
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LoginPage()),
        (Route<dynamic> route) => false,
      );
    }

    _getParticipants();
  }

  Future<Map<String, dynamic>?> openCamera(BuildContext context) async {
    WidgetsFlutterBinding.ensureInitialized();

    final cameras = await availableCameras();
    final firstCamera = cameras.first;

    print('First camera: ${cameras.length}');

    if (context.mounted) {
      Map<String, dynamic>? result = await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => CameraPage(camera: firstCamera),
        ),
      );

      return result;
    }
    return null;
  }

  Future<Map<String, dynamic>?> _pickSingleImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? selectedImage =
        await picker.pickImage(source: ImageSource.gallery);

    if (selectedImage != null) {
      Map<String, dynamic>? result = await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => DisplayPictureScreen(
            imagePath: selectedImage.path,
          ),
        ),
      );

      return result;
    }
    return null;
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
              Row(
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width * 0.6,
                    child: Wrap(
                      children: [
                        Text(
                          jsonDecode(widget.activity.name)['en'],
                          textAlign: TextAlign.start,
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                                  color:
                                      Theme.of(context).colorScheme.onPrimary,
                                  fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  Container(
                    height: 65,
                    width: 65,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.white,
                      ),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    padding: const EdgeInsets.all(0),
                    child: Center(
                      child: SizedBox.expand(
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.all(0),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              backgroundColor: Colors.white),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) {
                                  return BroadcastActivityPage(
                                    activity: widget.activity,
                                  );
                                },
                              ),
                            );
                          },
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Spacer(flex: 10),
                              Icon(
                                Icons.campaign,
                                color: Theme.of(context).colorScheme.onPrimary,
                              ),
                              const Spacer(flex: 1),
                              Text(
                                "Notify",
                                maxLines: 1,
                                overflow: TextOverflow.visible,
                                softWrap: false,
                                style: Theme.of(context)
                                    .textTheme
                                    .labelMedium
                                    ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .onPrimary),
                              ),
                              const Spacer(flex: 10),
                            ],
                          ),
                        ),
                      ),
                    ),
                  )
                ],
              ),
              const SizedBox(height: 18),
              IntrinsicHeight(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () => setState(() {
                        _currentTab = 'edit';
                      }),
                      child: Container(
                        decoration: BoxDecoration(
                          border: _currentTab == 'edit'
                              ? const Border(
                                  bottom: BorderSide(
                                    color: Color(0xFFFF3F25),
                                    width: 1.5,
                                  ),
                                )
                              : null,
                        ),
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 12),
                        child: Text(
                          "Edit",
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                                  color: _currentTab == 'edit'
                                      ? Theme.of(context).colorScheme.tertiary
                                      : Theme.of(context).colorScheme.onPrimary,
                                  fontSize: 18),
                        ),
                      ),
                    ),
                    const VerticalDivider(
                      color: Color(0xFFAEAEAE),
                      endIndent: 10,
                    ),
                    GestureDetector(
                      onTap: () => setState(() {
                        _currentTab = 'attendees';
                      }),
                      child: Container(
                        decoration: BoxDecoration(
                          border: _currentTab == 'attendees'
                              ? const Border(
                                  bottom: BorderSide(
                                    color: Color(0xFFFF3F25),
                                    width: 1.5,
                                  ),
                                )
                              : null,
                        ),
                        margin: const EdgeInsets.symmetric(horizontal: 20),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 12),
                        child: Text(
                          "Attendees",
                          style: Theme.of(context)
                              .textTheme
                              .bodyMedium
                              ?.copyWith(
                                  color: _currentTab == 'attendees'
                                      ? Theme.of(context).colorScheme.tertiary
                                      : Theme.of(context).colorScheme.onPrimary,
                                  fontSize: 18),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              _currentTab == 'edit'
                  ? Expanded(
                      child: SingleChildScrollView(
                        child: Form(
                          key: _formKey,
                          autovalidateMode: AutovalidateMode.disabled,
                          child: Column(
                            children: [
                              // Activity Name
                              TextInput(
                                textInputAction: TextInputAction.next,
                                controller: _nameControllers['en']!,
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter the name of the activity';
                                  }
                                  return null;
                                },
                                hintText: '*Activity Name',
                              ),
                              const SizedBox(height: 16),

                              // NOTES: The following fields are deprecated                  
                              // TextInput(
                              //   textInputAction: TextInputAction.next,
                              //   controller: _nameControllers['zh'] ??
                              //       TextEditingController(),
                              //   validator: (value) {
                              //     if (value == null || value.isEmpty) {
                              //       return 'Please enter the name of the activity';
                              //     }
                              //     return null;
                              //   },
                              //   hintText: '*Activity Name in Chinese',
                              // ),
                              // const SizedBox(height: 16),

                              // TextInput(
                              //   textInputAction: TextInputAction.next,
                              //   controller: _nameControllers['id'] ??
                              //       TextEditingController(),
                              //   validator: (value) {
                              //     if (value == null || value.isEmpty) {
                              //       return 'Please enter the name of the activity';
                              //     }
                              //     return null;
                              //   },
                              //   hintText: '*Activity Name in Malay',
                              // ),
                              // const SizedBox(height: 16),

                              // TextInput(
                              //   textInputAction: TextInputAction.next,
                              //   controller: _nameControllers['hi'] ??
                              //       TextEditingController(),
                              //   validator: (value) {
                              //     if (value == null || value.isEmpty) {
                              //       return 'Please enter the name of the activity';
                              //     }
                              //     return null;
                              //   },
                              //   hintText: '*Activity Name in Hindi',
                              // ),
                              // const SizedBox(height: 16),

                              // Description
                              TextInput(
                                textInputAction: TextInputAction.next,
                                controller: _descriptionControllers['en'] ??
                                    TextEditingController(),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return 'Please enter a description';
                                  }
                                  return null;
                                },
                                hintText: '*Description',
                                maxLength: 200,
                                maxLines: 6,
                              ),
                              // TextInput(
                              //   textInputAction: TextInputAction.next,
                              //   controller: _descriptionControllers['zh'] ??
                              //       TextEditingController(),
                              //   validator: (value) {
                              //     if (value == null || value.isEmpty) {
                              //       return 'Please enter a description';
                              //     }
                              //     return null;
                              //   },
                              //   hintText: '*Description in Chinese',
                              //   maxLength: 200,
                              //   maxLines: 6,
                              // ),
                              // TextInput(
                              //   textInputAction: TextInputAction.next,
                              //   controller: _descriptionControllers['id'] ??
                              //       TextEditingController(),
                              //   validator: (value) {
                              //     if (value == null || value.isEmpty) {
                              //       return 'Please enter a description';
                              //     }
                              //     return null;
                              //   },
                              //   hintText: '*Description in Malay',
                              //   maxLength: 200,
                              //   maxLines: 6,
                              // ),
                              // TextInput(
                              //   textInputAction: TextInputAction.next,
                              //   controller: _descriptionControllers['hi'] ??
                              //       TextEditingController(),
                              //   validator: (value) {
                              //     if (value == null || value.isEmpty) {
                              //       return 'Please enter a description';
                              //     }
                              //     return null;
                              //   },
                              //   hintText: '*Description in Hindi',
                              //   maxLength: 200,
                              //   maxLines: 6,
                              // ),
                              const SizedBox(height: 16),

                              // Number of Participants
                              Row(
                                children: [
                                  Expanded(
                                    child: TextInput(
                                      textInputAction: TextInputAction.next,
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
                                      textInputAction: TextInputAction.next,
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
                                      textInputAction: TextInputAction.next,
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
                                      textInputAction: TextInputAction.next,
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
                                      textInputAction: TextInputAction.next,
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
                                      textInputAction: TextInputAction.next,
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
                                textInputAction: TextInputAction.next,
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
                                textInputAction: TextInputAction.next,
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
                                textInputAction: TextInputAction.next,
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
                                textInputAction: TextInputAction.next,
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
                              // Add tags section
                              const SizedBox(height: 16),
                              _buildTagsSection(),
                              // Add media section
                              const SizedBox(height: 16),
                              _buildMediaSection(),
                              const SizedBox(height: 64),
                              // Submit Button
                              Padding(
                                padding: const EdgeInsets.only(bottom: 38.0),
                                child: SizedBox(
                                  width: double.infinity,
                                  height: 50.0,
                                  child: ElevatedButton(
                                    onPressed: _handleEditActivity,
                                    style: ElevatedButton.styleFrom(
                                      elevation: 5,
                                      backgroundColor:
                                          Theme.of(context).primaryColor,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                    ),
                                    child: Text(
                                      "Edit",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  : Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Volunteers (${_volunteers.length}/${widget.activity.noVolunteers})",
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: Theme.of(context).primaryColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            const SizedBox(height: 16.0),
                            _volunteers.isEmpty
                                ? Center(
                                    child: Text(
                                    "No volunteers yet",
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          fontSize: 16,
                                          fontStyle: FontStyle.italic,
                                        ),
                                  ))
                                : DataTable(
                                    headingRowHeight: 0,
                                    columns: [
                                      DataColumn(
                                        label: Text(
                                          "Name",
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                              ),
                                        ),
                                      ),
                                      DataColumn(
                                        label: Text(
                                          "Status",
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                              ),
                                        ),
                                      ),
                                    ],
                                    rows: _volunteers.map((volunteer) {
                                      return DataRow(cells: [
                                        DataCell(
                                          SizedBox(
                                            width: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.4,
                                            child: Text(
                                              volunteer.keys.first,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall
                                                  ?.copyWith(
                                                    fontSize: 16,
                                                  ),
                                            ),
                                          ),
                                        ),
                                        DataCell(
                                          SizedBox(
                                            width: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.4,
                                            child: Text(
                                              volunteer.values.first,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall
                                                  ?.copyWith(
                                                    fontSize: 16,
                                                  ),
                                            ),
                                          ),
                                        ),
                                      ]);
                                    }).toList(),
                                  ),
                            const SizedBox(height: 20.0),
                            Text(
                              "Participants (${_participants.length}/${widget.activity.noParticipant})",
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: Theme.of(context).primaryColor,
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            const SizedBox(height: 16.0),
                            _participants.isEmpty
                                ? Center(
                                    child: Text(
                                    "No participants yet",
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          fontSize: 16,
                                          fontStyle: FontStyle.italic,
                                        ),
                                  ))
                                : DataTable(
                                    headingRowHeight: 38,
                                    columns: [
                                      DataColumn(
                                        label: Text(
                                          "Name",
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                              ),
                                        ),
                                      ),
                                      DataColumn(
                                        label: Text(
                                          "Status",
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodySmall
                                              ?.copyWith(
                                                fontSize: 18,
                                                fontWeight: FontWeight.bold,
                                              ),
                                        ),
                                      ),
                                    ],
                                    rows: _participants.map((participant) {
                                      return DataRow(cells: [
                                        DataCell(
                                          SizedBox(
                                            width: MediaQuery.of(context)
                                                    .size
                                                    .width *
                                                0.4,
                                            child: Text(
                                              participant.entries.first.key,
                                              maxLines: 2,
                                              overflow: TextOverflow.ellipsis,
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodySmall
                                                  ?.copyWith(
                                                    fontSize: 16,
                                                  ),
                                            ),
                                          ),
                                        ),
                                        DataCell(
                                          Text(
                                            participant.entries.first.value,
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall
                                                ?.copyWith(
                                                  fontSize: 16,
                                                ),
                                          ),
                                        ),
                                      ]);
                                    }).toList(),
                                  ),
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
