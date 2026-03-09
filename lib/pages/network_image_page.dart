import 'package:flutter/material.dart';

class NetworkImagePage extends StatelessWidget {
  const NetworkImagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Network Image')),
      body: const Center(
        child: Image(
          image: NetworkImage(
            'https://raw.githubusercontent.com/rojasdev/images/refs/heads/main/coffee.jpg',
          ),
        ),
      ),
    );
  }
}
