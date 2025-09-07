import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:provider/provider.dart';
import 'package:shop_arena_sellers/mainScreens/items_screen.dart';
import 'package:shop_arena_sellers/splashScreen/splash_screen.dart';

import '../global/global.dart';
import '../models/brands.dart';
import '../providers/theme_provider.dart';

class BrandsUiWidget extends StatefulWidget {
  Brands? model;
  BuildContext? context;

  BrandsUiWidget({this.model, this.context});

  @override
  State<BrandsUiWidget> createState() => _BrandsUiWidgetState();
}

class _BrandsUiWidgetState extends State<BrandsUiWidget> {
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return GestureDetector(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (c) => ItemsScreen(
          model: widget.model
        )));
      },
      child: Card(
        elevation: 10,
        // shadowColor: Colors.black,
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: SizedBox(
            height: 270,
            width: MediaQuery.of(context).size.width,
            child: Column(
              children: [
                Image.network(widget.model!.thumbnailUrl.toString(), height: 220, fit: BoxFit.cover),
                const SizedBox(height: 1),
                Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Text(
                    widget.model!.brandTitle.toString(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      letterSpacing: 3,
                    ),
                  ),
                  IconButton(
                      onPressed: (){
                        deleteBrand(widget.model!.brandID.toString());
                      },
                      icon: const Icon(Icons.delete_sweep, color: Colors.pinkAccent,))
                ],)
              ],
            ),
          ),
        ),
      ),
    );
  }

  void deleteBrand(String brandUniqueId) {
    FirebaseFirestore.instance
        .collection("sellers")
        .doc(sharedPreferences!.getString("uid"))
        .collection("brands")
        .doc(brandUniqueId).delete();

    Fluttertoast.showToast(msg: "Brand Deleted Successfully!");
    Navigator.push(context, MaterialPageRoute(builder: (c) => SplashScreen()));
  }
}
