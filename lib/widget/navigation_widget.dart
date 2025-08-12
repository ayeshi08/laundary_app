import 'package:flutter/material.dart';
import 'package:laundary_app/styles/app_color.dart';

import '../screen/add_item_screen.dart';
import '../screen/home_screen.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../screen/setting_screen.dart';


class HomeScreenn extends StatefulWidget {
  @override
  _HomeScreennState createState() => _HomeScreennState();
}

class _HomeScreennState extends State<HomeScreenn> {
  int _selectedIndex = 2; // Start with the third icon selected

  // List of pages/screens for each navigation item
  static  List<Widget> _widgetOptions = <Widget>[
    HomeScreen(),
    SearchPage(),
    AddItemScreen(),
    NotificationsPage(),
    SettingScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // Function to change the color of the selected icon
  Color _getIconColor(int index) {
    return _selectedIndex == index ? MyAppColors.primarycolor : Colors.grey; // Customize the selected color here
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false, // Prevents resizing of the UI when keyboard opens
      body:
      Stack(
        children: [
          _widgetOptions[_selectedIndex],
        ],
      ),  // Show selected screen based on _selectedIndex
      bottomNavigationBar:

      Container(height: 50,
        color: Colors.white,
        child:
        BottomAppBar(
          color: Colors.grey.shade100,
          shape: CircularNotchedRectangle(),
          notchMargin: 10,// Notch shape
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                icon: Icon(Icons.home),
                onPressed: () {
                  _onItemTapped(0);
                },
                color: _getIconColor(0), // Set color based on selected index
              ),
              IconButton(
                icon: Icon(Icons.search),
                onPressed: () {
                  _onItemTapped(1);
                },
                color: _getIconColor(1), // Set color based on selected index
              ),
              SizedBox(), // Spacer in the middle for the Floating Action Button
              IconButton(
                icon: Icon(Icons.notifications),
                onPressed: () {
                  _onItemTapped(3);
                },
                color: _getIconColor(3), // Set color based on selected index
              ),
              IconButton(
                icon: Icon(Icons.account_circle),
                onPressed: () {
                  _onItemTapped(4);
                },
                color: _getIconColor(4), // Set color based on selected index
              ),
            ],
          ),
        ),
      ),
      
      floatingActionButton: 
      
      FloatingActionButton(
        onPressed: () {
          _onItemTapped(2);  // Navigate to the "Add" page (3rd item)
        },
        child: Icon(Icons.add, color: Colors.white),
        backgroundColor: MyAppColors.primarycolor,  // Replace with your primary color
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(80.0)),
        mini: true,
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,  // Places FAB in the center of the BottomAppBar
    );
  }
}

// Define the different pages/screens for each tab
class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Home Page'));
  }
}

class SearchPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Search Page'));
  }
}

class AddPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Add Page'));
  }
}

class NotificationsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Notifications Page'));
  }
}



// Custom Clipper for Bottom Navigation Bar Notch (rectangle in the middle)
// class CustomNavClipper extends CustomClipper<Path> {
//   @override
//   Path getClip(Size size) {
//     final path = Path();
//
//     // Start from the top-left corner
//     path.lineTo(0, 0);
//
//     // Create a rectangle for the notch in the middle
//     path.lineTo(size.width / 5, 0);  // Left side
//     path.lineTo(size.width / 5, size.height - 20);  // Left side near the notch
//     path.lineTo(size.width * 2 / 5, size.height);  // First part of notch (middle)
//     path.lineTo(size.width * 3 / 5, size.height);  // Second part of notch (middle)
//     path.lineTo(size.width * 4 / 5, size.height - 20);  // Right side near the notch
//     path.lineTo(size.width, 0);  // Right side (close the path)
//
//     // Return path
//     path.close();
//     return path;
//   }
//
//   @override
//   bool shouldReclip(CustomClipper<Path> oldClipper) {
//     return false;
//   }
// }
