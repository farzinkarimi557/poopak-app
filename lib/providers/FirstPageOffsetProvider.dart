import 'package:flutter/material.dart';
import 'package:flutter_inner_drawer/inner_drawer.dart';
import 'package:poopak_app/models/ScrollControllers.dart';

class PageOffsetAndDrawerNotifier with ChangeNotifier {
  double _offset = 0;
  bool _isBeingTapped = false;

  // GlobalKey<InnerDrawerState> _innerDrawerKey;

  PageOffsetAndDrawerNotifier() {
   Scrolls.scrollControllerHomePage.addListener(() {
      _offset = Scrolls.scrollControllerHomePage.offset;
      notifyListeners();
    });
  }
  set isTap (bool b){
    _isBeingTapped=b;
    notifyListeners();
  }

  // void drawerNotifier(GlobalKey<InnerDrawerState> innerDrawerKey) {
  //   _innerDrawerKey.currentState.toggle(direction: InnerDrawerDirection.end);

  // }

  double get offset => _offset;
  bool get isTap=>_isBeingTapped;
}
