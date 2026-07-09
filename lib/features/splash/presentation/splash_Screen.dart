import 'package:flutter/material.dart';
import 'package:mail_flow/core/routes.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pushReplacementNamed(context, authScreenRoute);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              'assets/images/Background.png',
            ), // your image path
            fit: BoxFit.cover, // makes image fill the screen
          ),
        ),
        child: Center(
          child: Image.asset('assets/images/mail_Logo.png'),
        ), // your page content
      ),
    );
  }
}
