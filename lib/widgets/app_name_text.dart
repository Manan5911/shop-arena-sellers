import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:shop_arena_sellers/widgets/title_text.dart';

class AppNameTextWidget extends StatelessWidget {
  const AppNameTextWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
        period: const Duration(seconds: 20),
        baseColor: Colors.purple,
        highlightColor: Colors.red,
        child: const TitleTextWidget(label: "Shop ARena", fontSize: 20,));
  }
}
