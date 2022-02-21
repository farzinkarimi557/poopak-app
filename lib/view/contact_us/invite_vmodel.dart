import 'package:flutter/cupertino.dart';

class InviteVModel with ChangeNotifier {
  double _offset=0;
  double get offset => _offset;

  set offset(double d) {
    _offset = d;
    notifyListeners();
  }



}
