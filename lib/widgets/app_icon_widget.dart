import 'dart:typed_data';
import 'package:flutter/material.dart';

class AppIconWidget extends StatelessWidget {
  final Uint8List? iconBytes;

  const AppIconWidget({super.key, this.iconBytes});

  @override
  Widget build(BuildContext context) {
    if (iconBytes != null && iconBytes!.isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.memory(
          iconBytes!,
          width: 36,
          height: 36,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => _placeholder(context),
        ),
      );
    }
    return _placeholder(context);
  }

  Widget _placeholder(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(
        Icons.apps,
        size: 18,
        color: Theme.of(context).textTheme.bodyMedium?.color,
      ),
    );
  }
}
