import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class FileImagePage extends StatefulWidget {
  const FileImagePage({super.key});

  @override
  State<FileImagePage> createState() => _FileImagePageState();
}

class _FileImagePageState extends State<FileImagePage> {
  File? selectedImage;
  final ImagePicker picker = ImagePicker();

  Future<void> pickImage() async {
    final XFile? picked = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85, // compress slightly
    );

    if (picked != null) {
      setState(() {
        selectedImage = File(picked.path);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("File Image Demo"),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: pickImage,
        child: const Icon(Icons.image),
      ),
      body: Center(
        child: selectedImage == null
            ? const Text("Tap button to pick image from device")
            : Image.file(
                selectedImage!,
                width: 320,
                fit: BoxFit.contain,
              ),
      ),
    );
  }
}
