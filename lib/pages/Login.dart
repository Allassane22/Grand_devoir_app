import 'package:flutter/material.dart';
import 'package:gestion_librairie/components/my_TextField.dart';
import 'package:gestion_librairie/components/my_button.dart';
import 'package:gestion_librairie/components/square_tile.dart';
import 'package:gestion_librairie/data/auth.dart';
import 'package:gestion_librairie/pages/home.dart';
import 'package:lottie/lottie.dart';

class Login extends StatelessWidget {
  Login({super.key});
  final usernameController = TextEditingController();
  final passwordContoller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[300],
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Lottie.asset("assets/images/Books.json", height: 90),
          //Welcome Text
          Text(
            "Content de vous revoir, vous nous avez manqué",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 18,
              fontFamily: 'NotoSerif',
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 20),

          //Username TextField
          MyTextfield(
            hinText: "username",
            controller: usernameController,
            ObscureText: false,
          ),

          SizedBox(height: 20),

          //password Textfield
          MyTextfield(
            controller: passwordContoller,
            hinText: "password",
            ObscureText: true,
          ),

          SizedBox(height: 10),
          //forgot password
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  "forgot Password",
                  style: TextStyle(color: Colors.grey[600]),
                ),
              ],
            ),
          ),

          SizedBox(height: 20),

          //button for sing in
          MyButton(
            onTap: () {
              if (cheickLoggin(
                usernameController.text.trim(),
                passwordContoller.text.trim(),
              )) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => Home()),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Nom d'utilisateur ou mot de passe invalide"),
                  ),
                );
              }
            },
          ),

          SizedBox(height: 20),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0),
            child: Row(
              children: [
                //trait verticale de droite
                Expanded(
                  child: Divider(thickness: 0.5, color: Colors.grey[400]),
                ),

                //message au centre
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Text(
                    'ou contunier avec ',
                    style: TextStyle(color: Colors.grey[700], fontSize: 15),
                  ),
                ),

                //trait verticale de droite
                Expanded(
                  child: Divider(thickness: 0.5, color: Colors.grey[400]),
                ),
              ],
            ),
          ),

          SizedBox(height: 40),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,

            children: [
              //google button
              SquareTile(imagePath: "assets/images/google-icon-logo.svg"),

              SizedBox(width: 35),

              //apple button
              SquareTile(imagePath: "assets/images/apple-logo.svg"),
            ],
          ),
        ],
      ),
    );
  }
}
