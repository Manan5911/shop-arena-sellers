import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:provider/provider.dart';
import 'package:shop_arena_sellers/mainScreens/earning_screen.dart';
import 'package:shop_arena_sellers/mainScreens/order_history.dart';
import 'package:shop_arena_sellers/mainScreens/shifted_parcels_screen.dart';
import '../global/global.dart';
import '../providers/theme_provider.dart';
import '../splashScreen/splash_screen.dart';
import '../widgets/app_name_text.dart';
import '../widgets/subtitle_text.dart';
import '../widgets/title_text.dart';
import 'order_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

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
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Visibility(
              visible: false,
              child: Padding(
                padding: EdgeInsets.all(18.0),
                child: TitleTextWidget(
                    label: "Please login to have unlimited access"),
              ),
            ),
            Visibility(
              visible: true,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                child: Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Theme.of(context).cardColor,
                          border: Border.all(
                              color: Theme.of(context).colorScheme.background,
                              width: 3),
                          image: DecorationImage(image: NetworkImage(sharedPreferences!.getString("photoUrl")!),
                          fit: BoxFit.fill)),
                    ),
                    const SizedBox(width: 15,),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TitleTextWidget(label: sharedPreferences!.getString("name")!),
                        const SizedBox(height: 6,),
                        SubtitleTextWidget(label: sharedPreferences!.getString("email")!)
                      ],
                    )
                  ],
                ),
              ),
            ),
            const SizedBox(height: 15,),
            Padding(
              padding: const EdgeInsets.all(14.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Divider(thickness: 1.5,),
                  const SizedBox(height: 10,),
                  TitleTextWidget(label: "General"),
                  const SizedBox(height: 10,),
                  ListTile(onTap: (){
                    Navigator.push(
                        context, MaterialPageRoute(builder: (c) => EarningScreen()));
                  }, title: const SubtitleTextWidget(label: "My Earnings"), leading: Image.asset("assets/images/money.png", height: 34,),
                    trailing: Icon(IconlyLight.arrowRight2),
                  ),
                  ListTile(onTap: (){
                    Navigator.push(
                        context, MaterialPageRoute(builder: (c) => OrdersScreen()));
                  }, title: const SubtitleTextWidget(label: "New Orders"), leading: Image.asset("assets/images/bag/order_svg.png", height: 34,),
                    trailing: Icon(IconlyLight.arrowRight2),
                  ),
                  ListTile(onTap: (){
                    Navigator.push(
                        context, MaterialPageRoute(builder: (c) => OrderHistoryScreen()));
                  }, title: const SubtitleTextWidget(label: "Order History"), leading: Image.asset("assets/images/profile/recent.png", height: 34,),
                    trailing: Icon(IconlyLight.arrowRight2),
                  ),
                  ListTile(onTap: (){
                    Navigator.push(
                        context, MaterialPageRoute(builder: (c) => ShiftedParcelsScreen()));
                  }, title: const SubtitleTextWidget(label: "Shifted Parcels"), leading: Image.asset("assets/images/profile/not-yet-received.png", height: 34,),
                    trailing: Icon(IconlyLight.arrowRight2),
                  ),
                  const SizedBox(height: 10,),
                  const Divider(thickness: 1.5,),
                  const SizedBox(height: 10,),
                  TitleTextWidget(label: "Settings"),
                  const SizedBox(height: 10,),
                  SwitchListTile(
                    secondary: Image.asset("assets/images/profile/theme.png", height: 34,),
                      title: Text(
                          themeProvider.getIsDarkTheme ? "Dark Mode" : "Light Mode"
                      ),
                      value: themeProvider.getIsDarkTheme,
                      onChanged: (value) {
                        themeProvider.setDarkTheme(themeValue: value);
                      }),
                ],
              ),
            ),
            Center(child: ElevatedButton.icon(style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30.0)), backgroundColor: Colors.red),onPressed: (){
              FirebaseAuth.instance.signOut();
              Navigator.push(
                  context, MaterialPageRoute(builder: (c) => SplashScreen()));
            }, icon: const Icon(Icons.logout),label: const Text("Sign out")))
          ],
        ));
  }
}
