import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../widgets/title_text.dart';

class MyOrdersScreen extends StatelessWidget {
  const MyOrdersScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Center(child: TitleTextWidget(label: "MyOrdersScreen"),),
      ),
    );
  }
}
