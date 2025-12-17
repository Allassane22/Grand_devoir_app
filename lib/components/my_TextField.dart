import 'package:flutter/material.dart';

class MyTextfield extends StatelessWidget {
  final controller;
  final String hinText;
  final bool ObscureText;

  const MyTextfield({
    super.key,
    required this.controller,
    required this.hinText,
    required this.ObscureText,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25),
      child: TextField(
        controller: controller,
        obscureText: ObscureText,
        decoration: InputDecoration(
          //placeHolder
          hintText: hinText,

          border: OutlineInputBorder(
            borderRadius: BorderRadius.all(Radius.circular(25)),
          ),

          enabledBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Colors.white),
          ),

          focusedBorder: const OutlineInputBorder(
            borderSide: BorderSide(color: Colors.blue),
          ),

          fillColor: Colors.white,
          filled: true,
        ),
      ),
    );
  }
}
