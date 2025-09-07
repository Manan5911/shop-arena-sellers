import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:provider/provider.dart';
import 'package:shop_arena_sellers/global/global.dart';
import 'package:shop_arena_sellers/mainScreens/upload_brands_screen.dart';
import 'package:shop_arena_sellers/models/brands.dart';
import 'package:shop_arena_sellers/widgets/brands_ui_widget.dart';
import 'package:shop_arena_sellers/widgets/text_delegate_header.dart';
import '../consts/app_colors.dart';
import '../functions/functions.dart';
import '../providers/theme_provider.dart';
import '../push_notifications/push_notification_system.dart';
import '../splashScreen/splash_screen.dart';
import '../widgets/app_name_text.dart';
import '../widgets/subtitle_text.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  getSellerEarningsFromDatabase(){
    FirebaseFirestore.instance
        .collection("sellers")
        .doc(sharedPreferences!.getString("uid"))
        .get()
        .then((dataSnapshot){
          previousEarning = dataSnapshot.data()!["earnings"].toString();
    }).whenComplete((){
      restrictBlockedSellersFromUsingSellersApp();
    });
  }

  restrictBlockedSellersFromUsingSellersApp() async{
    await FirebaseFirestore.instance.collection("sellers").doc(sharedPreferences!.getString("uid")).get().then((snapshot){
      if(snapshot.data()!["status"] != "approved"){
        showReusableSnackBar(context, "You are blocked by admin!");
        showReusableSnackBar(context, "Contact admin: admin@gmail.com");

        FirebaseAuth.instance.signOut();
        Navigator.push(context, MaterialPageRoute(builder: (c) => SplashScreen()));
      }
    });
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    PushNotificationSystem pushNotificationSystem = PushNotificationSystem();
    pushNotificationSystem.whenNotificationReceived();
    pushNotificationSystem.generateDeviceRecognitionToken();
    getSellerEarningsFromDatabase();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset("assets/images/bag/shopping_cart.png"),
        ),
        title: const AppNameTextWidget(),
        actions: [
          IconButton(onPressed: () {
            Navigator.push(context,
                MaterialPageRoute(builder: (c) => const UploadBrandsScreen()));
          }, icon: const Icon(Icons.add_box_outlined))
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverPersistentHeader(
            pinned: true, delegate: TextDelegateHeader(title: "My Brands"),),
          StreamBuilder(
            stream: FirebaseFirestore.instance.collection("sellers").doc(
                sharedPreferences?.getString("uid"))
                .collection("brands")
                .orderBy("publishedDate", descending: true)
                .snapshots(),
            builder: (context, AsyncSnapshot dataSnapshot) {
              if (dataSnapshot.hasData) { // if brands exist
                //display brands
                return SliverStaggeredGrid.countBuilder(
                    crossAxisCount: 1,
                    staggeredTileBuilder: (c) => const StaggeredTile.fit(1),
                    itemBuilder: (context, index) {
                      Brands brandsModel = Brands.fromJson(dataSnapshot.data.docs[index].data() as Map<String, dynamic>);
                      return BrandsUiWidget(model: brandsModel, context: context,);
                    },
                    itemCount: dataSnapshot.data.docs.length);
              }
              else {
                return const SliverToBoxAdapter(
                    child: Center(child: Text("No Brands Available")));
              }
            },)
        ],
      ),
    );
  }
}
