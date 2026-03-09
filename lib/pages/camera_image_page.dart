import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;
import 'package:image/image.dart' as img;

class CameraImagePage extends StatefulWidget {
  const CameraImagePage({super.key});

  @override
  State<CameraImagePage> createState() => _CameraImagePageState();
}

class _CameraImagePageState extends State<CameraImagePage> {
  File? capturedImage;
  final ImagePicker picker = ImagePicker();
  bool isUploading = false;
  final String apiUrl = "http://pzf.22b.mytemp.website/appapi/apiv2.php";

  /* **********************************************
  This is where you take a photo from camera
  ********************************************** */
  Future<void> takePicture() async {
    final XFile? photo = await picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85, // initial compression
    );

    if (photo != null) {
      setState(() {
        capturedImage = File(photo.path);
      });
    }
  }

  /* **********************************************
  Resize image to a desired size (720px) before upload
  ********************************************** */
  Future<File> resizeImage(File originalFile, {int maxWidth = 720}) async {
    final bytes = await originalFile.readAsBytes();
    img.Image? image = img.decodeImage(bytes);
    if (image == null) return originalFile;

    // Resize if width > maxWidth
    if (image.width > maxWidth) {
      image = img.copyResize(image, width: maxWidth);
    }

    final resizedBytes = img.encodeJpg(image, quality: 85);

    final tempDir = Directory.systemTemp;
    final tempFile = File('${tempDir.path}/${originalFile.uri.pathSegments.last}');
    await tempFile.writeAsBytes(resizedBytes);

    return tempFile;
  }

  /* **********************************************
  Upload to API
  ********************************************** */
  Future<void> uploadImage() async {
    if (capturedImage == null) return;

    setState(() {
      isUploading = true;
    });

    try {
      // Resize image before upload
      final File resizedFile = await resizeImage(capturedImage!);

      final request = http.MultipartRequest('POST', Uri.parse(apiUrl));
      request.fields['action'] = 'upload_image';
      request.files.add(
        await http.MultipartFile.fromPath(
          'image',
          resizedFile.path,
          contentType: http.MediaType('image', 'jpeg'), // proper content type
        ),
      );

      final response = await request.send();

      if (response.statusCode == 200) {
        final respStr = await response.stream.bytesToString();
        // ignore: use_build_context_synchronously
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Upload successful: $respStr")),
        );
      } else {
        // ignore: use_build_context_synchronously
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Upload failed: ${response.statusCode}")),
        );
      }
    } catch (e) {
      // ignore: use_build_context_synchronously
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error uploading image: $e")),
      );
    } finally {
      setState(() {
        isUploading = false;
      });
    }
  }

  /* **********************************************
  User Interface
  ********************************************** */
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Camera Image Demo"),
      ),
      body: Center(
        child: capturedImage == null
            ? const Text("Tap the camera button to take a picture")
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.file(
                    capturedImage!,
                    width: 300,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton.icon(
                    onPressed: isUploading ? null : uploadImage,
                    icon: isUploading
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            ),
                          )
                        : const Icon(Icons.cloud_upload),
                    label: Text(isUploading ? "Uploading..." : "Save to Server"),
                  )
                ],
              ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: takePicture,
        child: const Icon(Icons.camera_alt),
      ),
    );
  }
}
