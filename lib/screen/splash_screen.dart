


import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


import '../widget/navigation_widget.dart';
import 'home_screen.dart';



class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    // Delay for 3 seconds before navigating to the home screen
    Future.delayed(Duration(seconds: 3), () {

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeScreenn()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar( ),
      body: Center(
        child:

         Image.asset('assets/images/splashLogo.png'),
          //Image(image: AssetImage("assets/images/splashLogo.png"),

      ),
    );

  }
}