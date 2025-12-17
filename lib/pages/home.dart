import 'package:flutter/material.dart';
import 'package:gestion_librairie/data/liste_livre.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: Text(
          "Ma bibliotèque",
          style: TextStyle(
            color: Colors.white,
            fontFamily: 'NotoSerif',
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView.builder(
        itemCount: livres.length,
        itemBuilder: (context, index) {
          return SizedBox(
            height: 60,
             
            child: ListTile(
              leading: Image.asset(livres[index].imagePath, height: 400),

              title: Text(livres[index].name),
            ),
          );
        },
      ),
    );
  }
}
