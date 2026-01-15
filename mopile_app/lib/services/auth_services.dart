import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../functions/get_size.dart';
import '../models/user_model.dart';
import '../screens/splash_screens/splash_screen.dart';
import '../screens/user_screens/home.dart';

class Auth {
  static Future<void> register(
      {required UserModel userModel, required ctx}) async {
    String error;
    try {
      print("object>>>>>>>>>>>>>>>>>>>>>>>>>>>>> 1");
      print(userModel.email);
      print(userModel.pass);
      final credential =
          await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: userModel.email,
        password: userModel.pass,
      );
      print("object>>>>>>>>>>>>>>>>>>>>>>>>>>>>>  2");

      final User? auth = FirebaseAuth.instance.currentUser;
      await FirebaseFirestore.instance.collection("Users").add({
        'name': userModel.name,
        'email': userModel.email,
        'password': userModel.pass,
        'phone': userModel.phone,
        'rule': userModel.type,
        'id': auth!.uid,
        'admin': userModel.admin
      });

      SharedPreferences prefs = await SharedPreferences.getInstance();

      prefs.setString('userType', userModel.type!);

      Navigator.pushReplacement(ctx, MaterialPageRoute(builder: (context) {
        return UserHomeScreen();
      }));


    } on FirebaseAuthException catch (e) {
      if (e.code == 'weak-password') {
        error = 'The password provided is too weak.';
        showSnackBar(ctx, error);
      } else if (e.code == 'email-already-in-use') {
        error = 'The account already exists for that email.';
        showSnackBar(ctx, error);
      }
    }
  }

  static Future<void> login(
      {required String email, required String pass, required ctx}) async {
    String error = '';
    try {
      final User? auth = FirebaseAuth.instance.currentUser;
      print(">>>>>>>>>>>>>>>>>>>enter login function");
      final credential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: pass)
          .then((value) async {
        if (Navigator.canPop(ctx)) {
          Navigator.pop(ctx);
        }
        try {
          QuerySnapshot inventory = await FirebaseFirestore.instance
              .collection("Users")
              .where('email', isEqualTo: email)
              .get();

          String action = inventory.docs[0]['rule'];
          bool admin = inventory.docs[0]['admin'];
          print(admin);
          print(">>>>>>>>>>>>>>>>>>>enter login function");

          SharedPreferences prefs = await SharedPreferences.getInstance();

          prefs.setString('userType', action!);
          Navigator.pushReplacement(ctx, MaterialPageRoute(builder: (context) {
            return UserHomeScreen();
          }));


        } catch (e) {}
      });
    } on FirebaseAuthException catch (e) {
      showSnackBar(ctx, e.code);
      print(">>>>>>>>>>>>>>>>>>>error");
      if (e.code == 'user-not-found') {
        error = 'No user found for that email.';

        print(error);
      } else if (e.code == 'wrong-password') {
        error = 'Wrong password provided for that user.';
        showSnackBar(ctx, error);
      }
    } catch (e) {
      print(e.toString());
    }
  }

  static Future<void> resetPassword({required email, required ctx}) async {
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: email,
      );
      // Show a success message or navigate to a success screen
      showSnackBar(ctx, 'check your email');
    } catch (error) {
      // Handle any errors that occur during password reset
      print('Error sending password reset email: $error');
      ScaffoldMessenger.of(ctx).showSnackBar(
        SnackBar(
          content:
              Text('Error sending password reset email. Please try again.'),
        ),
      );
    }
  }

  static Future<void> logOut(context) async {
    try {
      await FirebaseAuth.instance.signOut();
      for (; Navigator.canPop(context);) Navigator.pop(context);
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) {
        return SplashScreen();
      }));
    } catch (e) {
      print('Error logging out: $e');
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error logging out. Please try again.'),
        ),
      );
    }
  }
}
