import 'package:flutter/material.dart';
import 'package:poopak_app/models/ScrollControllers.dart';

class CurrentTab extends ChangeNotifier {
  int _currentTab = 2;

  int get currentTab => _currentTab;

  void changeTab(int index) {
    if (index != 2&&Scrolls.scrollControllerHomePage.hasClients) Scrolls.scrollControllerHomePage.dispose();
    if(index==2)Scrolls.scrollControllerHomePage=ScrollController();
    _currentTab = index;
    notifyListeners();
  }
}
