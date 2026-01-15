import 'package:flutter/material.dart';
import '../../consts_statics/colors.dart';
import '../../widgets/custome_button.dart';
import '../auth_screens/login.dart';



class SplashScreen extends StatefulWidget {
   SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  bool isstart=false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: KprimaryColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          mainAxisSize: MainAxisSize.max,
          children: [
            Image.asset(
              "assets/images/logo.png",
              height: 300,
              width: 300,
              fit: BoxFit.fill,
            ),
             Text(
             'Pet Connect',
              style: TextStyle(
                  fontSize: 32, fontFamily: "Pacifico", color: Colors.white),
            ),
            const SizedBox(height: 50,),
            isstart? Container(
              width: 100,
              height: 100,
              child: CircularProgressIndicator(color: KButtonColor,),
            ): CustomButton(
              text: 'Get Started',
              function: (){
                isstart=true;
                setState(() {});
                Future.delayed(Duration(seconds: 2),() {
                  isstart=false;
                  setState(() {});
                },).then((value) {
                  Navigator.pushReplacement(context,
                  MaterialPageRoute(builder: (context) {
                    return LoginPage();
                  }));
                });
              },
            )
          ],
        ),
      ),
    );
  }
}


