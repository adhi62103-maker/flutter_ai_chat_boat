import 'package:flutter/material.dart';
import 'package:flutter_ai_chat_boat/view.dart';
import 'package:lottie/lottie.dart';

class Splash extends StatelessWidget {
  const Splash({super.key});

  @override
  Widget build(BuildContext context) {
    Future.delayed(Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Screen()),
      );
    });
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(child: Lottie.asset("assets/aa.json")));
  }
}
