import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shop_arena_sellers/global/global.dart';

import '../models/address.dart';
import '../splashScreen/splash_screen.dart';

class AddressDesign extends StatelessWidget {
  Address? model;
  String? orderStatus;
  String? orderId;
  String? sellerId;
  String? orderByUser;
  String? totalAmount;

  AddressDesign(
      {this.model,
      this.orderStatus,
      this.orderId,
      this.sellerId,
      this.orderByUser,
      this.totalAmount});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.all(10.0),
          child: Text(
            "Shipping Details: ",
            style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
          ),
        ),
        const SizedBox(
          height: 6.0,
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 90, vertical: 5),
          width: MediaQuery.of(context).size.width,
          child: Table(
            children: [
              TableRow(children: [
                const Text(
                  "Name",
                  style: TextStyle(color: Colors.grey),
                ),
                Text(
                  model!.name.toString(),
                  style: const TextStyle(color: Colors.grey),
                ),
              ]),
              const TableRow(children: [
                SizedBox(
                  height: 2,
                ),
                SizedBox(
                  height: 2,
                ),
              ]),
              TableRow(children: [
                const Text(
                  "Phone Number",
                  style: TextStyle(color: Colors.grey),
                ),
                Text(
                  model!.phoneNumber.toString(),
                  style: const TextStyle(color: Colors.grey),
                ),
              ]),
            ],
          ),
        ),
        const SizedBox(
          height: 20,
        ),
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Text(
            model!.completeAddress.toString(),
            textAlign: TextAlign.justify,
            style: const TextStyle(
              color: Colors.grey,
            ),
          ),
        ),
        GestureDetector(
          onTap: (){
            if(orderStatus == "normal"){
              FirebaseFirestore.instance.collection("sellers").doc(sharedPreferences!.getString("uid")).update({
                "earnings": (double.parse(previousEarning)) + (double.parse(totalAmount!)),
              }).whenComplete((){
                FirebaseFirestore.instance.collection("orders").doc(orderId).update({
                  "status": "shifted"
                }).whenComplete((){
                  FirebaseFirestore.instance.collection("users").doc(orderByUser)
                      .collection("orders")
                      .doc(orderId)
                      .update({
                      "status": "shifted"
                  }).whenComplete((){
                    Fluttertoast.showToast(msg: "Confirmed Successfully.");
                    Navigator.push(context, MaterialPageRoute(builder: (context) => SplashScreen()));
                  });
                });
              });
            }
            else if(orderStatus == "shifted"){
              Navigator.push(context, MaterialPageRoute(builder: (context) => SplashScreen()));
            }
            else if(orderStatus == "ended"){
              Navigator.push(context, MaterialPageRoute(builder: (context) => SplashScreen()));
            }
            else {
              Navigator.push(context, MaterialPageRoute(builder: (context) => SplashScreen()));
            }
          },
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Container(
              decoration: const BoxDecoration(
                  gradient: LinearGradient(
                      colors: [
                        Colors.purple,
                        Colors.red,
                      ],
                      begin: FractionalOffset(0.0, 0.0),
                      end: FractionalOffset(1.0, 0.0),
                      stops: [0.0, 1.0],
                      tileMode: TileMode.clamp)),
              width: MediaQuery.of(context).size.width - 40,
              height: orderStatus == "ended"
                  ? 60
                  : MediaQuery.of(context).size.height * 0.10,
              child: Center(
                child: Text(
                  orderStatus == "ended"
                      ? "Go Back"
                      : orderStatus == "shifted"
                          ? "Go Back"
                          : orderStatus == "normal"
                              ? "Packed &\nshifted to the nearest pickup point.\nClick to confirm"
                              : "",
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
