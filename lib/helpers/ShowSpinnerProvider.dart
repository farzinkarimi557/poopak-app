import 'package:flutter/material.dart';


class SpinnerShow extends ChangeNotifier {
  bool showSpinner;
  String errorMassage='';
  SpinnerShow() {
    showSpinner = false;
  }

  void errorMassageShow(String error){
    errorMassage=error;
    notifyListeners();
  }

  void spinChange() {
    showSpinner = (!showSpinner);
    notifyListeners();
  }
}