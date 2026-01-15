
import 'package:flutter/material.dart';

import '../consts_statics/colors.dart';


class RegisterRow extends StatelessWidget {
  RegisterRow({
    required this.text,
    required this.screen,
    super.key,
  });

  String text;
  Widget screen;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          "don't have an account ?",
          style: TextStyle(
            color: KprimaryColor,
          ),
        ),
        GestureDetector(
          onTap: () {
            Navigator.pushReplacement(context,
                MaterialPageRoute(builder: (context) {
                  return screen;
                }));
          },
          child: Text(
            "  Register ",
            style:  TextStyle(
              color: KButtonColor,
            ),
          ),
        )
      ],
    );
  }
}