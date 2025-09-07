import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shop_arena_sellers/global/global.dart';
import 'package:shop_arena_sellers/splashScreen/splash_screen.dart';

class EarningScreen extends StatefulWidget {

  @override
  State<EarningScreen> createState() => _EarningScreenState();
}

class _EarningScreenState extends State<EarningScreen> {

  String totalSellerEarnings = "";

  readTotalEarnings() async {
    await FirebaseFirestore.instance.collection("sellers").doc(sharedPreferences!.getString("uid")).get().then((snap){
      setState(() {
        totalSellerEarnings = snap.data()!["earnings"].toString();
      });
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    readTotalEarnings();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
              "₹ "+ totalSellerEarnings,
                style: const TextStyle(
                  fontSize: 36,
                  color: Colors.white, fontWeight: FontWeight.bold
                ),
              ),
              const SizedBox(height: 10,),
              const Text(
                "Total Earnings",
                style: TextStyle(
                  fontSize: 20,
                  color: Colors.grey,
                  letterSpacing: 3,
                  fontWeight: FontWeight.bold
                ),
              ),
              const SizedBox(height: 20, width: 200, child: Divider(color: Colors.white, thickness: 1.5,),),
              const SizedBox(height: 40.0,),
              Card(
                color: Colors.white54,
                margin: EdgeInsets.symmetric(vertical: 40, horizontal: 100),
                child: ListTile(
                  leading: const Icon(Icons.arrow_back, color: Colors.white,),
                  onTap: (){
                    Navigator.push(
                        context, MaterialPageRoute(builder: (c) => SplashScreen()));
                  },
                  title: const Text(
                    "Go Back",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16
                    ),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
