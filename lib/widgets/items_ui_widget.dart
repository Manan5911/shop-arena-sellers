import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shop_arena_sellers/mainScreens/item_details_screen.dart';
import 'package:shop_arena_sellers/mainScreens/items_screen.dart';
import 'package:shop_arena_sellers/models/items.dart';

import '../models/brands.dart';
import '../providers/theme_provider.dart';

class ItemsUiWidget extends StatefulWidget {
  Items? model;
  BuildContext? context;

  ItemsUiWidget({this.model, this.context});

  @override
  State<ItemsUiWidget> createState() => _ItemsUiWidgetState();
}

class _ItemsUiWidgetState extends State<ItemsUiWidget> {
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return GestureDetector(
      onTap: (){
        Navigator.push(context, MaterialPageRoute(builder: (c) => ItemsDetailsScreen(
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
                const SizedBox(height: 2,),
                Text(
                  widget.model!.itemTitle.toString(),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    letterSpacing: 3,
                  ),
                ),
                const SizedBox(height: 2),
                Image.network(widget.model!.thumbnailUrl.toString(), height: 220, fit: BoxFit.cover),
                const SizedBox(height: 4),
                Text(
                  widget.model!.itemInfo.toString(),
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
