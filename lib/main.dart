import 'package:flutter/material.dart';
import 'package:poopak_app/pages/BuyPage/BuySetTime.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'file:///I:/pflutter/poopak_app/lib/providers/CurrentTabProvider.dart';
import 'package:poopak_app/providers/drawerOffsetProvider.dart';
import 'package:poopak_app/pages/FirstPage.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
          accentColor: Color(0xFF5f51ba),
          visualDensity: VisualDensity.adaptivePlatformDensity,
          fontFamily: 'NotoArabic',
          ),
      home: ChangeNotifierProvider<CurrentTab>(
          create: (context) => CurrentTab(),
          child: ChangeNotifierProvider(
              create: (context) => DrawerOffsetNotifier(),
              child: Directionality(
                  textDirection: TextDirection.rtl, child: ChangeNotifierProvider(
                  create: (context) => BuyValuableNotifier(),
                  child: BuyPage())))),
    );
  }
}
