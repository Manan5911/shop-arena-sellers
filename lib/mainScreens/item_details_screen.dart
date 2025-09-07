import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shimmer/shimmer.dart';
import 'package:shop_arena_sellers/models/items.dart';
import 'package:shop_arena_sellers/splashScreen/splash_screen.dart';

import '../global/global.dart';
import '../widgets/title_text.dart';

class ItemsDetailsScreen extends StatefulWidget {
  Items? model;

  ItemsDetailsScreen({this.model});

  @override
  State<ItemsDetailsScreen> createState() => _ItemsDetailsScreenState();
}

class _ItemsDetailsScreenState extends State<ItemsDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: () {
              // Navigator.push(
              //     context, MaterialPageRoute(builder: (c) => RootScreen()));
            },
            icon: Icon(Icons.arrow_back_rounded)),
        title: Shimmer.fromColors(
            period: const Duration(seconds: 20),
            baseColor: Colors.purple,
            highlightColor: Colors.red,
            child: TitleTextWidget(
              label: widget.model!.itemTitle.toString(),
              fontSize: 20,
            )),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          deleteItem();
        },
        label: const Text("Delete this item"),
        icon: const Icon(
          Icons.delete_outline,
          color: Colors.white,
        ),
        backgroundColor: Colors.red,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
              height: 400,
              width: double.infinity,
              child: Image.network(widget.model!.thumbnailUrl.toString())),
          Padding(
            padding: const EdgeInsets.only(left: 8.0, top: 8.0),
            child: Text(
              widget.model!.itemTitle.toString(),
              textAlign: TextAlign.justify,
              style: const TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 20, color: Colors.red),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 8.0, right: 8.0, top: 6.0),
            child: Text(
              widget.model!.longDescription.toString(),
              textAlign: TextAlign.justify,
              style:
                  const TextStyle(fontWeight: FontWeight.normal, fontSize: 15),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Text(
              "₹${widget.model!.price}",
              textAlign: TextAlign.justify,
              style: const TextStyle(
                  fontWeight: FontWeight.bold, fontSize: 30, color: Colors.red),
            ),
          ),
        ],
      ),
    );
  }

  void deleteItem() {
    FirebaseFirestore.instance
        .collection("sellers")
        .doc(sharedPreferences!.getString("uid"))
        .collection("brands")
        .doc(widget.model!.brandID)
        .collection("items")
        .doc(widget.model!.itemID)
        .delete()
        .then((value) {
      FirebaseFirestore.instance
          .collection("items")
          .doc(widget.model!.itemID)
          .delete();

      Fluttertoast.showToast(msg: "Item Deleted Successfully!");
      Navigator.push(context, MaterialPageRoute(builder: (c) => SplashScreen()));
    });
  }
}
