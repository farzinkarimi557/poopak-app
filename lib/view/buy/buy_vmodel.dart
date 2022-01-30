import 'package:flutter/material.dart';

class BuyVModel extends ChangeNotifier {
  Map<String, dynamic> _session = {};
  List<String> validator = [];
  int _pageCounter = 0;
  String? _caption;


  Map<String, dynamic> get session => _session;

  set session(Map<String, dynamic> s) {
    _session = s;
    notifyListeners();
  }

  void addSession(String key, dynamic value) {
    Map<String, dynamic> buffer = {key: value};
    _session.addEntries(buffer.entries);

    notifyListeners();
  }

  void deleteSession(String key) {
    _session.remove(key);
    notifyListeners();
  }
  void deleteSessionExtraWidget(String key,String value) {
    _session[key].remove(value);
    notifyListeners();
  }
  void deleteSessionSingleSelectListTile(String key, String key2) {
    _session[key][key2] = "";

    notifyListeners();
  }

  void deleteSessionMultiSelectListTile(String key, String key2, String value) {
    _session[key][key2] = [..._session[key][key2]];
    _session[key][key2].remove(value);

    notifyListeners();
  }





  int get pageCounter => _pageCounter;

  String? get caption => _caption;



//

  set pageCounter(int index) {
    _pageCounter = index;
    notifyListeners();
  }



  set caption(String? c) {
    _caption = c;
    notifyListeners();
  }




//
}
