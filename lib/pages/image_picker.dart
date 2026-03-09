import 'dart:io';
import 'package:image/image.dart' as img;

Future<File> resizeImage(File originalFile, {int maxWidth = 720}) async {
  // Read image as bytes
  final bytes = await originalFile.readAsBytes();
  
  // Decode image
  img.Image? image = img.decodeImage(bytes);
  if (image == null) return originalFile;

  // Resize maintaining aspect ratio
  if (image.width > maxWidth) {
    image = img.copyResize(
      image,
      width: maxWidth,
    );
  }

  // Encode back to JPEG with 85% quality
  final resizedBytes = img.encodeJpg(image, quality: 85);

  // Write to temporary file
  final tempDir = Directory.systemTemp;
  final tempFile = File('${tempDir.path}/${originalFile.uri.pathSegments.last}');
  await tempFile.writeAsBytes(resizedBytes);

  return tempFile;
}