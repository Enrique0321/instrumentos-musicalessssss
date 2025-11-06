import 'package:flutter/material.dart';

class MyTab extends StatelessWidget {
  final String? iconPath;
  final IconData? icon;
  final String text;
  const MyTab({
    super.key, 
    this.iconPath, 
    this.icon,
    required this.text,
  }) : assert(iconPath != null || icon != null, 'Debe proporcionar iconPath o icon');

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        icon != null
            ? Icon(icon, size: 36, color: Colors.grey[800])
            : Image.asset(iconPath!, width: 36, height: 36),
        const SizedBox(height: 4),
        Text(text, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
