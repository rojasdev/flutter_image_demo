import 'package:flutter/material.dart';

class AssetImagePage extends StatelessWidget {
  const AssetImagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Asset Image')),
      body: Center(
        child: Image.asset(
          'assets/wolf.png',
          width: 250,
        ),
      ),
    );
  }
}
