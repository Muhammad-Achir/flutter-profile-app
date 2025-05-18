import 'package:flutter/material.dart';

class ProfileChip extends StatelessWidget {
  final String label;
  final String iconPath; 

  const ProfileChip({super.key, required this.label, required this.iconPath});

  @override
  Widget build(BuildContext context) {
    return Chip(
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 18),
      avatar: Image.asset(iconPath, width: 16, height: 16, color: Colors.white),
      label: Text(label),
      backgroundColor: Colors.grey[900],
      labelStyle: const TextStyle(color: Colors.white),
      shape: const StadiumBorder(),
      side: BorderSide.none,
    );
  }
}
