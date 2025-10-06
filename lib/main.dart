import 'package:flutter/material.dart';
import 'package:youtube_explaination/Screens/catch_me_if_you_can.dart';
import 'package:youtube_explaination/Screens/first_screen.dart';
import 'package:youtube_explaination/Screens/grid_view_screen.dart';
import 'package:youtube_explaination/Screens/home_screen.dart';
import 'package:youtube_explaination/Screens/imageScreen.dart';
import 'package:youtube_explaination/Screens/interstellar.dart';
import 'package:youtube_explaination/Screens/list_view_screen.dart';
import 'package:youtube_explaination/Screens/login.dart';
import 'package:youtube_explaination/Screens/settings.dart';
import 'package:youtube_explaination/Screens/signup.dart';
import 'package:youtube_explaination/Screens/t.dart';
import 'package:youtube_explaination/Screens/testing.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Images(),
    );
  }
}