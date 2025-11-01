import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:youtube_explaination/Screens/apitest.dart';
import 'package:youtube_explaination/Screens/catch_me_if_you_can.dart';
import 'package:youtube_explaination/Screens/drawer_screen.dart';
import 'package:youtube_explaination/Screens/first_screen.dart';
import 'package:youtube_explaination/Screens/grid_view_screen.dart';
import 'package:youtube_explaination/Screens/home_screen.dart';
import 'package:youtube_explaination/Screens/imageScreen.dart';
import 'package:youtube_explaination/Screens/interstellar.dart';
import 'package:youtube_explaination/Screens/item_screen.dart';
import 'package:youtube_explaination/Screens/list_view_screen.dart';
import 'package:youtube_explaination/feature/auth/login/provider/login_provider.dart';
import 'package:youtube_explaination/feature/auth/login/view/login.dart';
import 'package:youtube_explaination/Screens/settings.dart';
import 'package:youtube_explaination/Screens/signup.dart';
import 'package:youtube_explaination/Screens/splash.dart';
import 'package:youtube_explaination/Screens/t.dart';
import 'package:youtube_explaination/Screens/testing.dart';
import 'package:youtube_explaination/feature/auth/register/provider/register_provider.dart';
import 'package:youtube_explaination/feature/auth/register/view/register.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();

  runApp(
    // EasyLocalization(
    //   supportedLocales: [Locale('en'), Locale('ar')],
    //   path: 'assets/translations', // <-- change the path of the translation files
    //   fallbackLocale: Locale('en'),
    //   child: MyApp(),
    // ),

    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LoginProvider()),
        ChangeNotifierProvider(create: (_) => RegisterProvider()),
      ],
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        // localizationsDelegates: context.localizationDelegates,
        // supportedLocales: context.supportedLocales,
        // locale: context.locale,
        debugShowCheckedModeBanner: false,
        home: RegisterScreen()
    );
  }
}