import 'package:flutter/material.dart';
import 'package:gestion_librairie/pages/home.dart';
import 'package:gestion_librairie/pages/login.dart';
import 'package:lottie/lottie.dart';

class Loading extends StatefulWidget {
  const Loading({super.key});

  @override
  State<Loading> createState() => _LoadingState();
}

class _LoadingState extends State<Loading> {
  final isconnect = false;
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 7), () {
      if (isconnect) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => Home()),
        );
      } else {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => Login()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [Lottie.asset("assets/images/Book.json")],
      ),
    );
  }
}
