import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SvgImagePage extends StatelessWidget {
  const SvgImagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SVG Image')),
      body: Center(
        child: SvgPicture.asset(
          'assets/wolf.svg',
          width: 200,
        ),
      ),
    );
  }
}
