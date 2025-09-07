import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shop_arena_sellers/splashScreen/splash_screen.dart';

import 'home_screen.dart';

class StatusBanner extends StatelessWidget {

  bool? status;
  String? orderStatus;

  StatusBanner({this.status, this.orderStatus});

  @override
  Widget build(BuildContext context) {
    String? message;
    IconData? iconData;

    status! ? iconData = Icons.done : iconData = Icons.cancel;
    status! ? message = "Successful" : message = "Unsuccessful";

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
            colors: [
              Colors.purple,
              Colors.red,
            ],
          begin: FractionalOffset(0.0, 0.0),
          end: FractionalOffset(1.0, 0.0),
          stops: [0.0, 1.0],
          tileMode: TileMode.clamp
        )
      ),
      height: 70,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [

          GestureDetector(
            onTap: (){
              Navigator.push(context, MaterialPageRoute(builder: (context) => SplashScreen()));
            },
            child: const Icon(
              Icons.arrow_back,
              color: Colors.black,
            ),
          ),

          //const SizedBox(width: 26,),

          Text(
            orderStatus == "ended" ? "Parcel delivered $message" : orderStatus == "shifted" ? "Parcel Shifted $message" : orderStatus == "normal" ? "Order placed $message" : "",
            style: const TextStyle(color: Colors.black, fontSize: 16),
          ),

          const SizedBox(width: 5,),

          CircleAvatar(
            radius: 10,
            backgroundColor: Colors.black,
            child: Center(
              child: Icon(
                iconData,
                color: Colors.white,
                size: 16,
              ),
            ),
          )
        ],
      ),
    );
  }
}
