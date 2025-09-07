import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../global/global.dart';
import '../mainScreens/login.dart';
import '../root_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  checkIfSellerRecordExists(User currentUser) async {
    await FirebaseFirestore.instance
        .collection("sellers")
        .doc(currentUser.uid)
        .get()
        .then((record) async {
      if (record.exists) {
        //if status is approved
        if (record.data()!["status"] == "approved") {
          sharedPreferences = await SharedPreferences.getInstance();
          await sharedPreferences!.setString("uid", record.data()!["uid"]);
          await sharedPreferences!.setString("email", record.data()!["email"]);
          await sharedPreferences!.setString("name", record.data()!["name"]);
          await sharedPreferences!
              .setString("photoUrl", record.data()!["photoUrl"]);

          if(mounted){
            Navigator.push(
                context, MaterialPageRoute(builder: (c) => const RootScreen()));
          }
        } else {
          //if status is not approved
          FirebaseAuth.instance.signOut();
          Navigator.pop(context);
          Fluttertoast.showToast(msg: "You've been BLOCKED by the admin!\nContact Admin: admin@shoparena.com");
        }
      } else {
        //if record does not exist
        FirebaseAuth.instance.signOut();
        Navigator.pop(context);
        Fluttertoast.showToast(msg: "Invalid credentials. Please try again!");
      }
    });
  }

  splashScreenTimer(){
    Timer(const Duration(seconds: 2), () async{
      // if user is already logged in
      if( FirebaseAuth.instance.currentUser != null){
        checkIfSellerRecordExists(FirebaseAuth.instance.currentUser!);
        Navigator.push(context, MaterialPageRoute(builder: (c) => RootScreen()));
      } else {
        Navigator.push(context, MaterialPageRoute(builder: (c) => LoginScreen()));
      }
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    splashScreenTimer();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      child: Container(
        decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF7B4C94),
                Color(0xFF7D82B9)
              ],
              begin: FractionalOffset(0.0, 0.0),
              end: FractionalOffset(1.0, 0.0),
              stops: [0.0, 1.0],
              tileMode: TileMode.clamp
            )
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset("assets/images/splash-logo.png"),
        ),
      ),
    );
  }
}
