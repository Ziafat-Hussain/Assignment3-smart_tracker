import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';
import '../providers/activity_provider.dart';

class CaptureScreen extends StatefulWidget {
  const CaptureScreen({super.key});

  @override
  State<CaptureScreen> createState() => _CaptureScreenState();
}

class _CaptureScreenState extends State<CaptureScreen> {
  XFile? image;
  Position? pos;

  Future<void> takePhoto() async {
    final img = await ImagePicker().pickImage(source: ImageSource.camera);
    if (img == null) return;

    final p = await Geolocator.getCurrentPosition();

    setState(() {
      image = img;
      pos = p;
    });
  }

  void save() {
    if (image == null || pos == null) return;

    Provider.of<ActivityProvider>(context, listen: false)
        .addActivity(pos!.latitude, pos!.longitude, image!.path);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Activity Saved")),
    );

    setState(() => image = null);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: image == null
              ? const Center(child: Text("No image"))
              : Image.file(File(image!.path)),
        ),
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: takePhoto,
                child: const Text("Take Photo"),
              ),
            ),
            Expanded(
              child: ElevatedButton(
                onPressed: save,
                child: const Text("Save"),
              ),
            ),
          ],
        )
      ],
    );
  }
}
