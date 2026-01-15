

import 'package:flutter/material.dart';
import 'package:mopile_app/consts_statics/colors.dart';

class AuthHead extends StatelessWidget {
  AuthHead({super.key,required this.name});
  String name;
  @override
  Widget build(BuildContext context) {
    return  Column(
      children: [
        const SizedBox(
          height: 75,
        ),
        Image.asset(
          "assets/images/logo.png",
          height: 100,
        ),
        const Align(
          alignment: Alignment.center,
          child: Text(
            "Pet Connect",
            style: TextStyle(
                fontSize: 32, fontFamily: "Pacifico", color: KprimaryColor),
          ),
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: Text(
            name,
            style: const TextStyle(fontSize: 18, color: Colors.white),
          ),
        ),
        const SizedBox(
          height: 20,
        ),
      ],
    );
  }
}