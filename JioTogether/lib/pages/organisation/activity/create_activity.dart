import 'package:camera/camera.dart';
import 'package:flutter/cupertino.dart';
import 'package:grpc/grpc.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/camera.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/services/translation_service.dart';
import 'package:jio_together/utils/helper.dart';
import 'package:jio_together/services/activity_service.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:jio_together/components/text_input.dart';
import 'package:jio_together/pages/organisation/activity/manage_activity.dart'
    as manage_activity;
import 'package:jio_together/services/grpc/activity/activity.pb.dart'
    as grpc_activity;
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:intl/intl.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';

class CreateActivityPage extends StatefulWidget {
  const CreateActivityPage({super.key});

  @override
  State<CreateActivityPage> createState() {
    return _CreateActivityPageState();
  }
}

class Debouncer {
  final int milliseconds;
  Timer? _timer;
  Debouncer({required this.milliseconds});
  void run(VoidCallback action) {
    if (_timer != null) {
      _timer!.cancel();
    }
    _timer = Timer(Duration(milliseconds: milliseconds), action);
  }
}

class _CreateActivityPageState extends State<CreateActivityPage> {
  final _formKey = GlobalKey<FormState>();
  String? _userId;

  final _debouncer = Debouncer(milliseconds: 1000);

  // TextEditingControllers for each field
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _nameControllerZh = TextEditingController();
  final TextEditingController _nameControlleriD = TextEditingController();
  final TextEditingController _nameControllerTa = TextEditingController();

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
  final TextEditingController _tagController = TextEditingController();

  String _currentTab = 'name';

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  // Define a list to hold selected images & Tags
  List<XFile> _media = [];
  List<String> _tags = [];

  //Media Upload Function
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
          _media.addAll(selectedImages.sublist(0, 5));
        });
        return;
      } else {
        setState(() {
          _media.addAll(selectedImages);
        });
      }
    }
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
    if (_tagController.text.isNotEmpty) {
      setState(() {
        _tags.add(_tagController.text);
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

  Future<void> _handleCreateActivity() async {
    if (_userId == null) {
      print('User ID is null');
      return;
    }
    ClientChannel channel = await createActivityChannel();
    ActivityService activityService = ActivityService(channel);

    if (_formKey.currentState!.validate()) {
      // Convert images to base64
      List<List<int>> mediaBytes = [];

      for (var image in _media) {
        File imageFile = File(image.path);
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
      // Extract date and time values to compute duration
      final startDate = _startDateController.text;
      final startTime = _startTimeController.text;
      final endDate = _endDateController.text;
      final endTime = _endTimeController.text;

      // Compute duration
      final duration = computeDuration(startDate, startTime, endDate, endTime);

      // Create a new Activity instance from form input
      final newActivity = grpc_activity.Activity(
        organiserid: _userId!,
        name: _nameController.text,
        description: _descriptionController.text,
        noparticipants: int.parse(_noParticipantsController.text),
        novolunteers: int.parse(_noVolunteersController.text),
        startdate: _startDateController.text,
        enddate: _endDateController.text,
        starttime: _startTimeController.text,
        endtime: _endTimeController.text,
        duration: duration,
        locationname: _locationNameController.text,
        locationline1: _locationLine1Controller.text,
        locationline2: _locationLine2Controller.text,
        locationpostal: _locationPostalController.text,
        media: mediaBytes,
        tags: _tags,
      );

      try {
        // Call the activity creation service
        await activityService.createActivity(newActivity);

        // Redirect to the next page (e.g., ManageActivityPage)
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(
              builder: (context) => const manage_activity.ManageActivityPage()),
          (Route<dynamic> route) => false,
        );
      } catch (e, stackTrace) {
        // Handle any errors during activity creation
        print('Error creating activity: $e');
        print('Stack trace: $stackTrace');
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
        _nameController.text = result['name'] ?? "";
        _descriptionController.text = result['description'] ?? "";
        _startDateController.text = result['startdate'] ?? "";
        _endDateController.text = result['enddate'] ?? "";
        _startTimeController.text = result['starttime'] ?? "";
        _endTimeController.text = result['endtime'] ?? "";
        _locationNameController.text = result['locationname'] ?? "";
        _locationLine1Controller.text = result['locationline1'] ?? "";
        _locationLine2Controller.text = result['locationline2'] ?? "";
        _locationPostalController.text = result['locationpostal'] ?? "";
        _tags = tags;
        // Handle the result
      }
    });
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
                      // Activity Name
                      TextInput(
                        controller: _nameController,
                        onChanged: (value) {
                          if (value.isEmpty) {
                            _nameControllerZh.clear();
                            _nameControlleriD.clear();
                            _nameControllerTa.clear();
                            return;
                          }
                          _debouncer.run(() {
                            TranslationService().translate(value, 'zh').then(
                                (response) => {
                                      _nameControllerZh.text =
                                          response.first.text
                                    });
                            TranslationService().translate(value, 'id').then(
                                (response) => {
                                      _nameControlleriD.text =
                                          response.first.text
                                    });
                            TranslationService().translate(value, 'hi').then(
                                (response) => {
                                      _nameControllerTa.text =
                                          response.first.text
                                    });
                          });
                        },
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter the name of the activity';
                          }
                          return null;
                        },
                        hintText: '*Activity Name',
                      ),
                      const SizedBox(height: 16),
                      TextInput(
                        controller: _nameControllerZh,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter the name of the activity';
                          }
                          return null;
                        },
                        hintText: '*Activity Name in Chinese',
                      ),
                      const SizedBox(height: 16),
                      TextInput(
                        controller: _nameControlleriD,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter the name of the activity';
                          }
                          return null;
                        },
                        hintText: '*Activity Name in Malay',
                      ),
                      const SizedBox(height: 16),
                      TextInput(
                        controller: _nameControllerTa,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter the name of the activity';
                          }
                          return null;
                        },
                        hintText: '*Activity Name in Hindi',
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
