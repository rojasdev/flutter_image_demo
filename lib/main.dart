import 'package:flutter/material.dart';
import 'pages/dashboard_page.dart';

void main() {
  runApp(const ImageDemoApp());
}

class ImageDemoApp extends StatelessWidget {
  const ImageDemoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Image Sources Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const DashboardPage(),
    );
  }
}

/*

Static inside app → Asset
From internet → Network + Cache
From camera/gallery → File
Vector icons → SVG

pubspec.yaml update dependencies

dependencies:
  flutter:
    sdk: flutter
  flutter_svg: ^2.0.9
  image_picker: ^1.0.7

create assets folder for images/svg and define in pubspec.yaml

flutter:
  assets:
    - assets/images/

sizing option

Image.asset(
  'assets/images/logo.png',
  width: 120,
  height: 120,
  fit: BoxFit.cover,
)
*/