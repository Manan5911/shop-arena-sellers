import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:shop_arena_sellers/mainScreens/upload_items_screen.dart';
import 'package:shop_arena_sellers/models/brands.dart';
import 'package:shop_arena_sellers/models/items.dart';
import 'package:shop_arena_sellers/widgets/items_ui_widget.dart';

import '../global/global.dart';
import '../widgets/app_name_text.dart';
import '../widgets/text_delegate_header.dart';

class ItemsScreen extends StatefulWidget {
  Brands? model;

  ItemsScreen({this.model});

  @override
  State<ItemsScreen> createState() => _ItemsScreenState();
}

class _ItemsScreenState extends State<ItemsScreen> {
  @override
  Widget build(BuildContext context) {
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
                MaterialPageRoute(builder: (c) => UploadItemsScreen(model: widget.model)));
          }, icon: const Icon(Icons.add_box_rounded))
        ],
      ),
      body: CustomScrollView(
        slivers: [
          SliverPersistentHeader(
            pinned: true, delegate: TextDelegateHeader(title: "My ${widget.model!.brandTitle}'s Items"),),
          StreamBuilder(
            stream: FirebaseFirestore.instance.collection("sellers").doc(
                sharedPreferences?.getString("uid"))
                .collection("brands")
                .doc(widget.model!.brandID)
                .collection("items")
                .orderBy("publishedDate", descending: true)
                .snapshots(),
            builder: (context, AsyncSnapshot dataSnapshot) {
              if (dataSnapshot.hasData) { // if brands exist
                //display brands
                return SliverStaggeredGrid.countBuilder(
                    crossAxisCount: 1,
                    staggeredTileBuilder: (c) => const StaggeredTile.fit(1),
                    itemBuilder: (context, index) {
                      Items itemsModel = Items.fromJson(dataSnapshot.data.docs[index].data() as Map<String, dynamic>);
                      return ItemsUiWidget(model: itemsModel, context: context,);
                    },
                    itemCount: dataSnapshot.data.docs.length);
              }
              else {
                return const SliverToBoxAdapter(
                    child: Center(child: Text("No Items Available")));
              }
            },)
        ],
      ),
    );
  }
}
