import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:built_collection/src/list.dart';
import 'package:camera/camera.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:jio_together/api_client/jiotogether_backend/lib/jiotogether_backend.dart';
import 'package:jio_together/components/text_input.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/camera.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/pages/organisation/activity/manage_activity.dart'
    as manage_activity;
import 'package:jio_together/services/activity_service.dart';
import 'package:jio_together/utils/helper.dart';

class CreateActivityDetails extends StatefulWidget {
  final Map<String, TextEditingController> nameControllers;

  final Map<String, TextEditingController> descriptionControllers;

  final TextEditingController noParticipantsController;
  final TextEditingController noVolunteersController;
  final TextEditingController startDateController;
  final TextEditingController endDateController;
  final TextEditingController startTimeController;
  final TextEditingController endTimeController;
  final TextEditingController locationNameController;
  final TextEditingController locationLine1Controller;
  final TextEditingController locationLine2Controller;
  final TextEditingController locationPostalController;
  final TextEditingController tagController;
  final List<String> tags;
  final List<XFile> media;

  const CreateActivityDetails({
    super.key,
    required this.nameControllers,
    required this.descriptionControllers,
    required this.noParticipantsController,
    required this.noVolunteersController,
    required this.startDateController,
    required this.endDateController,
    required this.startTimeController,
    required this.endTimeController,
    required this.locationNameController,
    required this.locationLine1Controller,
    required this.locationLine2Controller,
    required this.locationPostalController,
    required this.tagController,
    required this.tags,
    required this.media,
  });

  @override
  State<CreateActivityDetails> createState() {
    return _CreateActivityDetails();
  }
}

class _CreateActivityDetails extends State<CreateActivityDetails> {
  final _formKey = GlobalKey<FormState>();
  String? _userId;

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  // Media Upload Function
  // Function to pick images
  Future<void> _pickImages() async {
    final ImagePicker picker = ImagePicker();
    final List<XFile>? selectedImages = await picker.pickMultiImage();

    if (selectedImages != null) {
      if (selectedImages.length > 5) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('You can only upload up to 5 images'),
          ),
        );
        setState(() {
          widget.media.addAll(selectedImages.sublist(0, 5));
        });
        return;
      } else {
        setState(() {
          widget.media.addAll(selectedImages);
        });
      }
    }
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

  Future<void> _handleCreateActivity() async {
    if (_userId == null) {
      print('User ID is null');
      return;
    }
    final activityService = ActivityService();

    if (_formKey.currentState!.validate()) {
      // Convert images to bytes
      List<List<int>> mediaBytes = [];

      if (widget.media.isNotEmpty) {
        for (var image in widget.media) {
          File imageFile = File(image.path);
          // TODO: File validation (e.g., size, type)
          
          try {
            // Compress image
            List<int>? compressedImage =
                await FlutterImageCompress.compressWithFile(
              imageFile.absolute.path,
              quality: 70,
            );

            if (compressedImage != null) {
              mediaBytes.add(compressedImage);
            } else {
              print('Image compression failed');
            }
          } catch (e) {
            print('Error compressing image: $e');
          }
        }
      }

      // Extract date and time values to compute duration
      final startDate = widget.startDateController.text;
      final startTime = widget.startTimeController.text;
      final endDate = widget.endDateController.text;
      final endTime = widget.endTimeController.text;

      // Compute duration
      final duration = computeDuration(startDate, startTime, endDate, endTime);

      // Create a new Activity instance from form input
      // Form the name json
      Map<String, String> name = {};
      widget.nameControllers.forEach((key, value) {
        name[key] = value.text;
      });

      // Stringify the name json
      final nameJson = jsonEncode(name);

      // Form description json
      Map<String, String> description = {};
      widget.descriptionControllers.forEach((key, value) {
        description[key] = value.text;
      });

      // Stringify the description json
      final descriptionJson = jsonEncode(description);

      // final newActivity = ModelsActivity(
      //   organiserid: _userId!,
      //   name: nameJson,
      //   description: descriptionJson,
      //   noparticipants: int.parse(widget.noParticipantsController.text),
      //   novolunteers: int.parse(widget.noVolunteersController.text),
      //   startdate: widget.startDateController.text,
      //   enddate: widget.endDateController.text,
      //   starttime: widget.startTimeController.text,
      //   endtime: widget.endTimeController.text,
      //   duration: duration,
      //   locationname: widget.locationNameController.text,
      //   locationline1: widget.locationLine1Controller.text,
      //   locationline2: widget.locationLine2Controller.text,
      //   locationpostal: widget.locationPostalController.text,
      //   media: mediaBytes,
      //   tags: widget.tags,
      // );

      final newActivity = ModelsActivity((b) => b
        ..organiserId = _userId!
        ..name = nameJson
        ..description = descriptionJson
        ..noParticipants = int.parse(widget.noParticipantsController.text)
        ..noVolunteers = int.parse(widget.noVolunteersController.text)
        ..startDate = widget.startDateController.text
        ..endDate = widget.endDateController.text
        ..startTime = widget.startTimeController.text
        ..endTime = widget.endTimeController.text
        ..duration = duration
        ..locationName = widget.locationNameController.text
        ..locationLine1 = widget.locationLine1Controller.text
        ..locationLine2 = widget.locationLine2Controller.text
        ..locationPostal = widget.locationPostalController.text
        ..media = mediaBytes as ListBuilder<String>
        ..tags = widget.tags as ListBuilder<String>
      );

      try {
        // Call the activity creation service
        await activityService.createActivity(newActivity, mediaBytes);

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

  pickDate(
      {required BuildContext context,
      required TextEditingController controller}) async {
    DateTime? pickedDate = await showDatePicker(
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(context).colorScheme.copyWith(
                  primary: const Color(0xFFBCF2BA),
                ),
            datePickerTheme: const DatePickerThemeData(
              backgroundColor: Color(0xFFEDF2F6),
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(
                foregroundColor: Theme.of(context).colorScheme.onPrimary,
              ),
            ),
          ),
          child: child!,
        );
      },
      locale: Localizations.localeOf(context),
      context: context,
      initialDatePickerMode: DatePickerMode.year,
      lastDate: DateTime.now().add(const Duration(days: 365)),
      firstDate: DateTime.now(),
      initialDate: DateTime.now(),
    );
    if (pickedDate == null) return;
    controller.text = DateFormat('dd-MM-yyyy').format(pickedDate);
  }

  pickTime(
      {required BuildContext context,
      required TextEditingController controller}) async {
    TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      initialEntryMode: TimePickerEntryMode.input,
    );
    if (pickedTime == null) return;
    final now = DateTime.now();
    final formattedTime = DateFormat('HH:mm').format(DateTime(
        now.year, now.month, now.day, pickedTime.hour, pickedTime.minute));

    controller.text = formattedTime;
  }

  void showScanPopup({required BuildContext context}) {
    showCupertinoModalPopup<String>(
      context: context,
      builder: (BuildContext context) => CupertinoActionSheet(
        title: const Text("Upload activity Image"),
        message: const Text(
            "You can upload a flyer or poster for your activity to populate this page"),
        actions: <Widget>[
          CupertinoActionSheetAction(
            child: const Text("Camera"),
            onPressed: () => Navigator.pop(context, 'camera'),
          ),
          CupertinoActionSheetAction(
            child: const Text("Upload from Gallery"),
            onPressed: () => Navigator.pop(context, 'upload'),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          isDefaultAction: true,
          onPressed: () => Navigator.pop(context, null),
          child: const Text("Cancel"),
        ),
      ),
    ).then((String? value) async {
      Map<String, dynamic>? result;
      if (value == 'camera') {
        if (mounted) {
          result = await openCamera(context);
        }
      } else if (value == 'upload') {
        result = await _pickSingleImage();
      }

      if (result != null) {
        // Cast tags to List<String>
        List<String> tags =
            (result['tags'] as List).map((item) => item.toString()).toList();
        widget.nameControllers['en']!.text = result['name'] ?? "";
        widget.descriptionControllers['en']!.text = result['description'] ?? "";
        widget.startDateController.text = result['startdate'] ?? "";
        widget.endDateController.text = result['enddate'] ?? "";
        widget.startTimeController.text = result['starttime'] ?? "";
        widget.endTimeController.text = result['endtime'] ?? "";
        widget.locationNameController.text = result['locationname'] ?? "";
        widget.locationLine1Controller.text = result['locationline1'] ?? "";
        widget.locationLine2Controller.text = result['locationline2'] ?? "";
        widget.locationPostalController.text = result['locationpostal'] ?? "";

        widget.tags.clear();
        widget.tags.addAll(tags);

        // Handle the result
      }
    });
  }

  // Rendereres
  /// Function to build media section
  Widget _buildMediaSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          children: widget.media.map((image) {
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
                        widget.media.remove(image);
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
    if (widget.tagController.text.trim().isNotEmpty) {
      setState(() {
        widget.tags.add(widget.tagController.text.trim());
        widget.tagController.clear();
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
          children: widget.tags.map((tag) {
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
                  widget.tags.remove(tag);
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
                controller: widget.tagController,
                decoration: InputDecoration(
                  hintText: '*Add a tag',
                  hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Colors.grey), // Match hint text size and color
                  filled: true,
                  fillColor: Colors.white,
                  border: InputBorder.none,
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
              color: const Color(0xFFFF3F25),
              onPressed: _addTag,
            ),
          ],
        ),
      ],
    );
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
            Row(
              children: [
                Text(
                  "Create New Activity",
                  textAlign: TextAlign.start,
                  style: Theme.of(context).textTheme.bodyLarge,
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
                        // onPressed: () => openCamera(context),
                        onPressed: () => showScanPopup(
                          context: context,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Spacer(flex: 10),
                            Icon(
                              Icons.grain,
                              color: Theme.of(context).colorScheme.onPrimary,
                            ),
                            const Spacer(flex: 1),
                            Text(
                              "Scan",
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
            const SizedBox(height: 36),
            Expanded(
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  autovalidateMode: AutovalidateMode.disabled,
                  child: Column(
                    children: [
                      Text(
                        "Please fill in the additional details of your activity",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context).colorScheme.tertiary,
                              fontWeight: FontWeight.bold,
                              fontStyle: FontStyle.italic,
                            ),
                      ),
                      const SizedBox(height: 16),
                      // Number of Participants
                      Row(
                        children: [
                          Expanded(
                            child: TextInput(
                              controller: widget.noParticipantsController,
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
                              controller: widget.noVolunteersController,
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
                            // child: TextInput(
                            //   controller: widget.startDateController,
                            //   validator: (value) {
                            //     if (value == null || value.isEmpty) {
                            //       return 'Please enter the start date';
                            //     }
                            //     return null;
                            //   },
                            //   hintText: '*Start Date (DD-MM-YYYY)',
                            // ),
                            child: GestureDetector(
                              behavior: HitTestBehavior.translucent,
                              onTap: () => pickDate(
                                  context: context,
                                  controller: widget.startDateController),
                              child: IgnorePointer(
                                child: TextFormField(
                                  controller: widget.startDateController,
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return 'Please enter the start date';
                                    }
                                    return null;
                                  },
                                  readOnly: true,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .primary,
                                      ),
                                  decoration: InputDecoration(
                                    hintStyle: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                            color: const Color(0xFFAEAEAE)),
                                    fillColor: const Color(0xFFFFFFFF),
                                    filled: true,
                                    hintText: '*Start Date',
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: const BorderSide(
                                        width: 0,
                                        style: BorderStyle.none,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            // child: TextInput(
                            //   controller: widget.endDateController,
                            //   validator: (value) {
                            //     if (value == null || value.isEmpty) {
                            //       return 'Please enter the end date';
                            //     }
                            //     return null;
                            //   },
                            //   hintText: '*End Date (DD-MM-YYYY)',
                            // ),
                            child: GestureDetector(
                              behavior: HitTestBehavior.translucent,
                              onTap: () => pickDate(
                                  context: context,
                                  controller: widget.endDateController),
                              child: IgnorePointer(
                                child: TextFormField(
                                  controller: widget.endDateController,
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return 'Please enter the end date';
                                    }
                                    return null;
                                  },
                                  readOnly: true,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .primary,
                                      ),
                                  decoration: InputDecoration(
                                    hintStyle: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                            color: const Color(0xFFAEAEAE)),
                                    fillColor: const Color(0xFFFFFFFF),
                                    filled: true,
                                    hintText: '*End Date (DD-MM-YYYY)',
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: const BorderSide(
                                        width: 0,
                                        style: BorderStyle.none,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      // Time Row
                      Row(
                        children: [
                          Expanded(
                            // child: TextInput(
                            //   controller: widget.startTimeController,
                            //   validator: (value) {
                            //     if (value == null || value.isEmpty) {
                            //       return 'Please enter the start time';
                            //     }
                            //     return null;
                            //   },
                            //   hintText: '*Start Time (HH:MM)',
                            // ),
                            child: GestureDetector(
                              behavior: HitTestBehavior.translucent,
                              onTap: () => pickTime(
                                  context: context,
                                  controller: widget.startTimeController),
                              child: IgnorePointer(
                                child: TextFormField(
                                  controller: widget.startTimeController,
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return 'Please enter the start time';
                                    }
                                    return null;
                                  },
                                  readOnly: true,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .primary,
                                      ),
                                  decoration: InputDecoration(
                                    hintStyle: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                            color: const Color(0xFFAEAEAE)),
                                    fillColor: const Color(0xFFFFFFFF),
                                    filled: true,
                                    hintText: '*Start Time',
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: const BorderSide(
                                        width: 0,
                                        style: BorderStyle.none,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            // child: TextInput(
                            //   controller: widget.endTimeController,
                            //   validator: (value) {
                            //     if (value == null || value.isEmpty) {
                            //       return 'Please enter the end time';
                            //     }
                            //     return null;
                            //   },
                            //   hintText: '*End Time (HH:MM)',
                            // ),
                            child: GestureDetector(
                              behavior: HitTestBehavior.translucent,
                              onTap: () => pickTime(
                                  context: context,
                                  controller: widget.endTimeController),
                              child: IgnorePointer(
                                child: TextFormField(
                                  controller: widget.endTimeController,
                                  validator: (value) {
                                    if (value == null || value.trim().isEmpty) {
                                      return 'Please enter the end time';
                                    }
                                    return null;
                                  },
                                  readOnly: true,
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .primary,
                                      ),
                                  decoration: InputDecoration(
                                    hintStyle: Theme.of(context)
                                        .textTheme
                                        .bodyMedium
                                        ?.copyWith(
                                            color: const Color(0xFFAEAEAE)),
                                    fillColor: const Color(0xFFFFFFFF),
                                    filled: true,
                                    hintText: '*End Time',
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: const BorderSide(
                                        width: 0,
                                        style: BorderStyle.none,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      // Location Name and Address
                      TextInput(
                        controller: widget.locationNameController,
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
                        controller: widget.locationLine1Controller,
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
                        controller: widget.locationLine2Controller,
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
                        controller: widget.locationPostalController,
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
