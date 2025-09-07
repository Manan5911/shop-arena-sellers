import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:shop_arena_sellers/providers/theme_provider.dart';
import 'package:shop_arena_sellers/splashScreen/splash_screen.dart';

import 'consts/theme_data.dart';
import 'firebase_options.dart';
import 'mainScreens/register.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SharedPreferences sharedPreferences = await SharedPreferences.getInstance();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]).then((_){
    runApp(const MyApp());
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_){
          return ThemeProvider();
        })
      ],
      child: Consumer<ThemeProvider>(
          builder: (context, themeProvider, child) {
            return MaterialApp(
              title: 'ShopArena Sellers App',
              theme: Styles.themeData(isDarkTheme: themeProvider.getIsDarkTheme, context: context),
              debugShowCheckedModeBanner: false,
              home: const SplashScreen(),
              routes: {
                RegisterScreen.routeName: (context) => const RegisterScreen()
              },
            );
          }
      ),
    );
  }
}