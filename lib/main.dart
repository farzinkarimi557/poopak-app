import 'package:flutter/material.dart';
import 'package:poopak_app/pages/BuyPage/BuySetTime.dart';
import 'package:poopak_app/providers/CityProvider.dart';
import 'package:poopak_app/providers/CurrentTabProvider.dart';
import 'package:poopak_app/providers/FirstPageOffsetProvider.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:poopak_app/providers/drawerOffsetProvider.dart';
import 'providers/CurrentTabProvider.dart';
import 'package:poopak_app/pages/FirstPage.dart';
import 'package:poopak_app/providers/ProductService.dart';
import 'package:poopak_app/services/AuthProvider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  // This widget is the root of your application.
  const MyApp({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        theme: ThemeData(
          primaryColor: Color(0xFF5f51ba),
          backgroundColor: Colors.blueGrey[50],
          accentColor: Color(0xFF5f51ba),
          visualDensity: VisualDensity.adaptivePlatformDensity,
          fontFamily: 'NotoArabic',
        ),
        home: Builder(
          builder: (BuildContext context) {
            ResponsiveApp.setMq(context);
            return Directionality(
                textDirection: TextDirection.rtl,
                child: MultiProvider(providers: [
                  ChangeNotifierProvider(create: (_) => DrawerOffsetNotifier()),
                  ChangeNotifierProvider(
                    create: (_) => CurrentTab(),
                  ),
                  ChangeNotifierProvider(
                    create: (context) => UserServices(),
                  ),
                ], child: FirstPage()));
          },
        ));
  }
}

class ResponsiveApp {
  static MediaQueryData? _mediaQueryData;

  MediaQueryData get mq => _mediaQueryData!;

  static void setMq(BuildContext context) {
    _mediaQueryData = MediaQuery.of(context);
  }
}
