import 'dart:ui';

import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:page_transition/page_transition.dart';
import 'package:poopak_app/helpers/const.dart';
import 'package:poopak_app/models/Products.dart';
import 'package:poopak_app/pages/BuyPage/DatePickerWidget.dart';
import 'package:poopak_app/pages/BuyPage/widget1.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:provider/provider.dart';


class BuyPage extends StatefulWidget {
  BuyPage(this.product);

  Products product;

  @override
  _BuyPageState createState() => _BuyPageState();
}

class _BuyPageState extends State<BuyPage> {
  GlobalKey<NavigatorState> materialKey=GlobalKey<NavigatorState>();
  ScrollController scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          shadowColor: Colors.transparent,
          backgroundColor: Colors.transparent,
          leading: IconButton(
              icon: Icon(
                EvaIcons.arrowForward,
                color: Colors.black,
              ),
              onPressed: () => Navigator.of(context).pop()),
        ),
        body: Container(
          height: height,
          width: width,
          child: Stack(
            children: [
              Positioned(
                height: height*0.68,
                width: width * 0.96,
                top: height * 0.14,
                right: width * 0.04,
                child: MaterialApp(

                  navigatorKey: materialKey,
                  initialRoute: '/w1',
                  routes: {
                    '/w1':(context)=>widget1(height, width, scrollController),
//                    '/caption':(context)=>captionWidget(),
//                    '/singleWidget':(context)=>SignleWidget(),
//                    '/locationWidget':(context)=>LocationPage(),

//                    '/payRocord':(context)=>payWidget()
                  },

                    onGenerateRoute: (settings) {
                    switch (settings.name){
                      case '/datePickWidget':
                        return PageTransition(
                          child: DatePickerWidget(),

                          type: PageTransitionType.fade,
                          settings: settings,
                        );
                        break;
                      default:
                        return null;
                    }
                  },
                ),
              ),
              Container(
                  alignment: Alignment.bottomRight,
                  width: width,
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                              decoration: BoxDecoration(
                                  color: Theme.of(context).accentColor,
                                  borderRadius: BorderRadius.circular(10)),
                              child: TextButton(
                                onPressed: () {
                                  materialKey.currentState.pushNamed('/datePickWidget');
                                },
                                child: Text(
                                  'ثبت و ادامه',
                                  style: TextStyle(color: Colors.white),
                                ),
                              )),
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(color: Colors.black),
                                  borderRadius: BorderRadius.circular(10)),
                              child: TextButton(
                                onPressed: () {
                                  materialKey.currentState.canPop()?
                                  materialKey.currentState.pop():Navigator.pop(context);;
                                },
                                child: Text(
                                  'بازگشت',
                                  style: TextStyle(color: Colors.black),
                                ),
                              )),
                        ),
                      )
                    ],
                  )),
              Container(
                  color: Colors.grey[50],
                  height: height * 0.13,
                  alignment: Alignment.topRight,
                  padding: EdgeInsets.only(right: 10),
                  child: Text(
                    'جزئیات سرویس',
                    style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}
