import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:pinput/pin_put/pin_put.dart';
import 'package:pinput/pin_put/pin_put_state.dart';
import 'package:provider/provider.dart';

enum auth { signIn, signUp }

//class PageOffsetNotifier with ChangeNotifier {
//  double _offset = 0;
//  double _page;
//
//  PageOffsetNotifier(PageController pageController) {
//    pageController.addListener(() {
//      _offset = pageController.offset;
//      _page = pageController.page;
//      notifyListeners();
//    });
//  }
//}

class AuthBuild extends StatefulWidget {
  @override
  _AuthBuildState createState() => _AuthBuildState();
}

class _AuthBuildState extends State<AuthBuild> {
  PageController pageController = PageController();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: Container(
        width: 320,
        height: 320,
        child: Stack(
          children: [
            PageView(
              controller: pageController,
              children: [],
            ),
          ],
        ),
      ),
      contentPadding: EdgeInsets.all(1),
      elevation: 5,
    );
  }

  BoxDecoration get _pinPutDecoration {
    return BoxDecoration(
      border: Border.all(color: Colors.deepPurpleAccent),
      borderRadius: BorderRadius.circular(15.0),
    );
  }
}
