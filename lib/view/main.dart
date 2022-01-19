import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import 'package:poopak_app/providers/drawerOffsetProvider.dart';
import 'package:poopak_app/routes/setting_route.gr.dart';

import 'package:poopak_app/services/AuthProvider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  // This widget is the root of your application.
  MyApp({Key? key}) : super(key: key);
  final _appRouter = AppRouter();

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => UserServices()),
        ChangeNotifierProvider(
          create: (context) => DrawerOffsetNotifier(),
        )
      ],
      child: MaterialApp.router(
        routerDelegate: AutoRouterDelegate(_appRouter),
        routeInformationParser: _appRouter.defaultRouteParser(),
        theme: ThemeData(
          textTheme: TextTheme(headline1: TextStyle(fontSize: 12)),
          primaryColor: Color(0xFF5f51ba),
          backgroundColor: Colors.blueGrey[50],
          accentColor: Color(0xFF5f51ba),
          visualDensity: VisualDensity.adaptivePlatformDensity,
          fontFamily: 'NotoArabic',
        ),
//      builder: (context, child) {
//        ResponsiveApp.setMq(context);
//        return Directionality(
//            textDirection: TextDirection.rtl,
//            child: MultiProvider(providers: [
//              ChangeNotifierProvider(create: (_) => DrawerOffsetNotifier()),
//              ChangeNotifierProvider(
//                create: (_) => CurrentTab(),
//              ),
//              ChangeNotifierProvider(
//                create: (context) => UserServices(),
//              ),
//            ], child: FPage()));
//      },
      ),
    );
  }
}

class ResponsiveApp {
  static MediaQueryData? _mediaQueryData;

  MediaQueryData get mq => _mediaQueryData!;

  static void setMq(BuildContext context) {
    _mediaQueryData = MediaQuery.of(context);
  }
}
