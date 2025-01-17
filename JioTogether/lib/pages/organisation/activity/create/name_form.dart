import 'package:camera/camera.dart';
import 'package:flutter/cupertino.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/pages/common/camera.dart';
import 'package:jio_together/pages/common/login.dart';
import 'package:jio_together/pages/organisation/activity/create/description_form.dart';
import 'package:jio_together/services/translation_service.dart';
import 'package:jio_together/utils/helper.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:jio_together/components/text_input.dart';
import 'package:image_picker/image_picker.dart';

class CreateActivityNameForm extends StatefulWidget {
  const CreateActivityNameForm({super.key});

  @override
  State<CreateActivityNameForm> createState() {
    return _CreateActivityNameForm();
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

class _CreateActivityNameForm extends State<CreateActivityNameForm> {
  final _formKey = GlobalKey<FormState>();

  final _debouncer = Debouncer(milliseconds: 500);
  bool _translationLoading = false;

  // TextEditingControllers for each field

  final Map<String, TextEditingController> _nameControllers = {
    'en': TextEditingController(),
    'zh': TextEditingController(),
    'id': TextEditingController(),
    'hi': TextEditingController(),
  };

  final Map<String, TextEditingController> _descriptionControllers = {
    'en': TextEditingController(),
    'zh': TextEditingController(),
    'id': TextEditingController(),
    'hi': TextEditingController(),
  };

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

  List<String> _tags = [];
  final List<XFile> _media = [];

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    String? userId = await getUserId();

    if (userId == null) {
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

  Future<void> _runTranslationName(String value) async {
    _nameControllers['zh']!.text = value;
    _nameControllers['id']!.text = value;
    _nameControllers['hi']!.text = value;

    return;
    
    // DEPRECATED: Waste money

    // await Future.wait([
    //   TranslationService().translate(value, 'zh').then(
    //         (response) => {_nameControllers['zh']!.text = response.first.text},
    //       ),
    //   TranslationService().translate(value, 'id').then(
    //         (response) => {_nameControllers['id']!.text = response.first.text},
    //       ),
    //   TranslationService().translate(value, 'hi').then(
    //         (response) => {_nameControllers['hi']!.text = response.first.text},
    //       )
    // ]);
  }

  Future<void> _runTranslationDescription(String value) async {
    _descriptionControllers['zh']!.text = value;
    _descriptionControllers['id']!.text = value;
    _descriptionControllers['hi']!.text = value;

    return;

    // DEPRECATED: Waste money
    // TranslationService().translate(value, 'zh').then(
    //       (response) =>
    //           {_descriptionControllers['zh']!.text = response.first.text},
    //     );
    // TranslationService().translate(value, 'id').then(
    //       (response) =>
    //           {_descriptionControllers['id']!.text = response.first.text},
    //     );
    // TranslationService().translate(value, 'hi').then(
    //       (response) =>
    //           {_descriptionControllers['hi']!.text = response.first.text},
    //     );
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
        _nameControllers['en']!.text = result['name'] ?? "";
        _descriptionControllers['en']!.text = result['description'] ?? "";
        _startDateController.text = result['startdate'] ?? "";
        _endDateController.text = result['enddate'] ?? "";
        _startTimeController.text = result['starttime'] ?? "";
        _endTimeController.text = result['endtime'] ?? "";
        _locationNameController.text = result['locationname'] ?? "";
        _locationLine1Controller.text = result['locationline1'] ?? "";
        _locationLine2Controller.text = result['locationline2'] ?? "";
        _locationPostalController.text = result['locationpostal'] ?? "";
        _tags = tags;

        List<Future> futures = [];

        // Update translations
        if (result['name'] != "") {
          futures.add(_runTranslationName(result['name']));
        }

        if (result['description'] != "") {
          futures.add(_runTranslationDescription(result['description']));
        }

        // Wait for all futures to complete
        if (futures.isNotEmpty) {
          setState(() {
            _translationLoading = true;
          });

          await Future.wait(futures);

          if (mounted) {
            setState(() {
              _translationLoading = false;
            });
          }
        }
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
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Enter the name of the activity in English and we will (use to) translate it for you!",
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: Theme.of(context).colorScheme.tertiary,
                              fontWeight: FontWeight.bold,
                              fontStyle: FontStyle.italic,
                            ),
                      ),
                      const SizedBox(height: 16),
                      // Activity Name
                      TextInput(
                        controller: _nameControllers['en']!,
                        onChanged: (value) {
                          setState(() {
                            _translationLoading = true;
                          });

                          _debouncer.run(() {
                            _runTranslationName(value).then(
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
                            return 'Please enter the name of the activity';
                          }
                          return null;
                        },
                        hintText: '*Activity Name',
                      ),
                      const SizedBox(height: 16),

                      if (_translationLoading) ...[
                        const Padding(
                          padding: EdgeInsets.only(top: 8.0, bottom: 16.0),
                          child: LinearProgressIndicator(),
                        ),
                      ] else ...[
                        // TextInput(
                        //   controller: _nameControllers['zh']!,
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
                        //   controller: _nameControllers['id']!,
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
                        //   controller: _nameControllers['hi']!,
                        //   validator: (value) {
                        //     if (value == null || value.isEmpty) {
                        //       return 'Please enter the name of the activity';
                        //     }
                        //     return null;
                        //   },
                        //   hintText: '*Activity Name in Hindi',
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
                                          CreateActivityDescriptionForm(
                                        nameControllers: _nameControllers,
                                        descriptionControllers:
                                            _descriptionControllers,
                                        noParticipantsController:
                                            _noParticipantsController,
                                        noVolunteersController:
                                            _noVolunteersController,
                                        startDateController:
                                            _startDateController,
                                        endDateController: _endDateController,
                                        startTimeController:
                                            _startTimeController,
                                        endTimeController: _endTimeController,
                                        locationNameController:
                                            _locationNameController,
                                        locationLine1Controller:
                                            _locationLine1Controller,
                                        locationLine2Controller:
                                            _locationLine2Controller,
                                        locationPostalController:
                                            _locationPostalController,
                                        tagController: _tagController,
                                        tags: _tags,
                                        media: _media,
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
