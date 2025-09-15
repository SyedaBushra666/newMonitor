import 'dart:typed_data';

import 'package:flutter/material.dart';

class ScreenshotCard extends StatelessWidget {
  final Uint8List imageBytes;

  const ScreenshotCard({super.key, required this.imageBytes});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      clipBehavior: Clip.antiAlias,
      child: Image.memory(
        imageBytes,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
      ),
    );
  }
}
