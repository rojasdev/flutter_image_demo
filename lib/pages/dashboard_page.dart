import 'package:flutter/material.dart';
import '../models/menu_item.dart';
import '../widgets/menu_card.dart';

import 'asset_image_page.dart';
import 'network_image_page.dart';
import 'file_image_page.dart';
import 'svg_image_page.dart';
import 'camera_image_page.dart';
import 'gallery_page.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final menus = [
      MenuItem(
        title: 'Asset Image',
        icon: Icons.image,
        page: const AssetImagePage(),
      ),
      MenuItem(
        title: 'Network Image',
        icon: Icons.public,
        page: const NetworkImagePage(),
      ),
      MenuItem(
        title: 'File Image',
        icon: Icons.folder,
        page: const FileImagePage(),
      ),
      MenuItem(
        title: 'SVG Image',
        icon: Icons.format_shapes,
        page: const SvgImagePage(),
      ),
      MenuItem(
        title: "Camera Image",
        icon: Icons.camera_alt,
        page: const CameraImagePage(),
      ),
      MenuItem(
        title: "Gallery",
        icon: Icons.photo_library,
        page: const GalleryPage(),
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Image Sources Dashboard')),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: menus.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
        ),
        itemBuilder: (context, index) {
          final item = menus[index];
          return MenuCard(
            title: item.title,
            icon: item.icon,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => item.page),
              );
            },
          );
        },
      ),
    );
  }
}
