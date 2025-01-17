import 'package:camera/camera.dart';
import 'package:flutter/cupertino.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/camera.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/pages/organisation/activity/create/details.dart';
import 'package:jio_together/services/translation_service.dart';
import 'package:jio_together/utils/helper.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:jio_together/components/text_input.dart';
import 'package:image_picker/image_picker.dart';

class CreateActivityDescriptionForm extends StatefulWidget {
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

  const CreateActivityDescriptionForm({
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
  State<CreateActivityDescriptionForm> createState() {
    return _CreateActivityDescriptionForm();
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

class _CreateActivityDescriptionForm
    extends State<CreateActivityDescriptionForm> {
  final _formKey = GlobalKey<FormState>();

  final _debouncer = Debouncer(milliseconds: 500);
  bool _translationLoading = false;

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    String? userId = await getUserId();

    if (userId == null) {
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

  Future<void> _runTranslation(String value) async {

    widget.descriptionControllers['zh']!.text = value;
    widget.descriptionControllers['id']!.text = value;
    widget.descriptionControllers['hi']!.text = value;

    return;

    // DEPRECATED: Waste money

    // await Future.wait([
    //   TranslationService().translate(value, 'zh').then(
    //         (response) => {
    //           widget.descriptionControllers['zh']!.text = response.first.text
    //         },
    //       ),
    //   TranslationService().translate(value, 'id').then(
    //         (response) => {
    //           widget.descriptionControllers['id']!.text = response.first.text
    //         },
    //       ),
    //   TranslationService().translate(value, 'hi').then(
    //         (response) => {
    //           widget.descriptionControllers['hi']!.text = response.first.text
    //         },
    //       )
    // ]);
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
        widget.descriptionControllers['en']!.text = result['description'] ?? "";
        widget.startDateController.text = result['startdate'] ?? "";
        widget.endDateController.text = result['enddate'] ?? "";
        widget.startTimeController.text = result['starttime'] ?? "";
        widget.endTimeController.text = result['endtime'] ?? "";
        widget.locationNameController.text = result['locationname'] ?? "";
        widget.locationLine1Controller.text = result['locationline1'] ?? "";
        widget.locationLine2Controller.text = result['locationline2'] ?? "";
        widget.locationPostalController.text = result['locationpostal'] ?? "";

        if (result['description'] != null) {
          setState(() {
            _translationLoading = true;
          });
          _runTranslation(result['description']);
          setState(() {
            _translationLoading = false;
          });
        }

        if (result['tags'] != null) {
          widget.tags.clear();
          widget.tags.addAll(tags);
        }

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
                      Text(
                        "Enter the description of the activity in English and we will (use to) translate it for you!",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context).colorScheme.tertiary,
                              fontWeight: FontWeight.bold,
                              fontStyle: FontStyle.italic,
                            ),
                      ),
                      const SizedBox(height: 16),
                      // Activity Name
                      TextInput(
                        controller: widget.descriptionControllers['en']!,
                        onChanged: (value) {
                          setState(() {
                            _translationLoading = true;
                          });

                          _debouncer.run(() {
                            _runTranslation(value).then(
                              (value) => setState(
                                () {
                                  _translationLoading = false;
                                },
                              ),
                            );
                          });
                        },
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

                      if (_translationLoading) ...[
                        const Padding(
                          padding: EdgeInsets.only(top: 8.0, bottom: 16.0),
                          child: LinearProgressIndicator(),
                        ),
                      ] else ...[
                        const SizedBox(height: 16),
                        // TextInput(
                        //   controller: widget.descriptionControllers['zh']!,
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
                        // const SizedBox(height: 16),
                        // TextInput(
                        //   controller: widget.descriptionControllers['id']!,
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
                        // const SizedBox(height: 16),
                        // TextInput(
                        //   controller: widget.descriptionControllers['hi']!,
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
                        // const SizedBox(height: 16),
                        // Submit Button
                        Padding(
                          padding: const EdgeInsets.only(bottom: 38.0),
                          child: SizedBox(
                            width: double.infinity,
                            height: 50.0,
                            child: ElevatedButton(
                              onPressed: () {
                                if (_formKey.currentState!.validate()) {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          CreateActivityDetails(
                                        nameControllers: widget.nameControllers,
                                        descriptionControllers:
                                            widget.descriptionControllers,
                                        noParticipantsController:
                                            widget.noParticipantsController,
                                        noVolunteersController:
                                            widget.noVolunteersController,
                                        startDateController:
                                            widget.startDateController,
                                        endDateController:
                                            widget.endDateController,
                                        startTimeController:
                                            widget.startTimeController,
                                        endTimeController:
                                            widget.endTimeController,
                                        locationNameController:
                                            widget.locationNameController,
                                        locationLine1Controller:
                                            widget.locationLine1Controller,
                                        locationLine2Controller:
                                            widget.locationLine2Controller,
                                        locationPostalController:
                                            widget.locationPostalController,
                                        tagController: widget.tagController,
                                        tags: widget.tags,
                                        media: widget.media,
                                      ),
                                    ),
                                  );
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                elevation: 5,
                                backgroundColor: Theme.of(context).primaryColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Text(
                                "Next",
                                style: Theme.of(context).textTheme.bodyMedium,
                              ),
                            ),
                          ),
                        ),
                      ],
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
