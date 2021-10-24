import 'package:flutter/material.dart';

//
//class PageOffsetNotifier with ChangeNotifier {
//  double? _offset;
//
//  double? _page;
//
//  PageOffsetNotifier(PageController pageController) {
//    pageController.addListener(() {
//      _offset = pageController.offset;
//      _page = pageController.page;
//      notifyListeners();
//    });
//  }
//
//  double? get offset => _offset;
//
//  double? get page => _page;
//}