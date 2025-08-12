import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;  // Title to display in the AppBar
  final List<Widget> actions;  // Actions (like buttons) in the AppBar
  final double height;  // Custom height for the AppBar

  // Constructor to allow customization of title, actions, and height
  const CustomAppBar({
    Key? key,
    required this.title,
    this.actions = const [],
    this.height = 12, // Default to the default AppBar height
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(title),
      actions: actions,
      backgroundColor: Colors.white,  // Set the background color
      //elevation: 4.0,  // Adjust elevation for shadow effect
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(height); // Custom height
}
