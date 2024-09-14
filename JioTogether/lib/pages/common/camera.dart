import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:jio_together/components/top_nav.dart';
import 'package:jio_together/services/ai-service.dart';

class CameraPage extends StatefulWidget {
  const CameraPage({
    super.key,
    required this.camera,
  });

  final CameraDescription camera;

  @override
  CameraPageState createState() => CameraPageState();
}

class CameraPageState extends State<CameraPage> {
  late CameraController _controller;
  late Future<void> _initializeControllerFuture;

  bool _flashOn = false;

  @override
  void initState() {
    super.initState();
    _controller = CameraController(
      widget.camera,
      ResolutionPreset.high,
    );

    _initializeControllerFuture = _controller.initialize();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(120),
        child: TopNav(action: "Cancel"),
      ),
      body: Flexible(
        child: Stack(
          children: [
            SizedBox(
              height: double.infinity,
              child: FutureBuilder<void>(
                future: _initializeControllerFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.done) {
                    return SizedBox(
                        width: size.width,
                        height: (size.height - 24),
                        child: FittedBox(
                          fit: BoxFit.cover,
                          child: SizedBox(
                            width: 100,
                            child: CameraPreview(_controller),
                          ),
                        ));
                  } else {
                    return const Center(child: CircularProgressIndicator());
                  }
                },
              ),
            ),
            Align(
              alignment: Alignment.topRight,
              child: Container(
                padding: const EdgeInsets.only(top: 28, right: 28),
                child: IconButton(
                  onPressed: () {
                    setState(() {
                      _flashOn = !_flashOn;
                    });
                  },
                  iconSize: 48.0,
                  color: _flashOn
                      ? const Color(0xFFEDFB92)
                      : const Color(0xFF747474),
                  icon: const Icon(
                    Icons.bolt,
                    semanticLabel: 'Toggle Flash',
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child:
                  Column(mainAxisAlignment: MainAxisAlignment.end, children: [
                Container(
                  padding: const EdgeInsets.only(bottom: 72),
                  child: Container(
                    width: 88,
                    height: 72,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16)),
                    child: Center(
                      child: SizedBox.expand(
                        child: IconButton(
                          icon: Icon(Icons.camera, size: 56),
                          onPressed: () async {
                            try {
                              await _initializeControllerFuture;
                              _controller.setFlashMode(
                                  _flashOn ? FlashMode.always : FlashMode.off);
                              final image = await _controller.takePicture();

                              if (!context.mounted) return;

                              await Navigator.of(context).push(
                                MaterialPageRoute(
                                  builder: (context) => DisplayPictureScreen(
                                    imagePath: image.path,
                                    fromCamera: true,
                                  ),
                                ),
                              );
                            } catch (e) {
                              // ignore: avoid_print
                              print(e);
                            }
                          },
                        ),
                      ),
                    ),
                  ),
                )
              ]),
            )
          ],
        ),
      ),
    );
  }
}

class DisplayPictureScreen extends StatefulWidget {
  final bool? fromCamera;

  const DisplayPictureScreen(
      {super.key, required this.imagePath, this.fromCamera});

  final String imagePath;

  @override
  DisplayPictureScreenState createState() => DisplayPictureScreenState();
}

class DisplayPictureScreenState extends State<DisplayPictureScreen> {
  bool _isUploading = false;

  void _scanAndReturn() async {
    setState(() {
      _isUploading = true;
    });
    try {
      // TODO: AI Service down for now
      // final response = await AiService().parseImage(File(widget.imagePath));
      // print(response);
    } catch (e) {
      print(e);
    } finally {
      setState(() {
        _isUploading = false;
      });
    }

    if (widget.fromCamera != null) {
      Navigator.pop(context);
    }

    Navigator.pop(context, {'recylable': "test"});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const PreferredSize(
        preferredSize: Size.fromHeight(120),
        child: TopNav(action: "Cancel"),
      ),
      body: Stack(
        children: [
          Align(
              alignment: Alignment.center,
              child: Image.file(File(widget.imagePath))),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.only(bottom: 64, left: 64, right: 64),
              child: SizedBox(
                width: double.infinity,
                height: 50.0,
                child: _isUploading
                    ? const Center(
                        child: CircularProgressIndicator(),
                      )
                    : ElevatedButton(
                        onPressed: () => _scanAndReturn(),
                        style: ElevatedButton.styleFrom(
                          elevation: 5,
                          backgroundColor: Theme.of(context).primaryColor,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: Text(
                          "Upload",
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ),
              ),
            ),
          )
        ],
      ),
    );
  }
}
