import 'package:flutter/material.dart';

class MyButton extends StatelessWidget {
  final onTap;
  const MyButton({super.key,
   required this.onTap
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
       onTap: onTap ,
      child: Container(
        padding: EdgeInsets.only(top: 8, bottom: 8, left: 60, right: 60),
        decoration: BoxDecoration(
          color: Colors.black,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          "Sing in",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
