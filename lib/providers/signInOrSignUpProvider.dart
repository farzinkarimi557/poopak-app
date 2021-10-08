import 'package:flutter/material.dart';
import 'package:poopak_app/models/Design/AuthPopUpDesign.dart';


class SigninSignUpNotifier extends ChangeNotifier {
  LoginType _loginType = LoginType.SignIn;
  int? _cachePin ;
  String? cacheNumber;
  bool _hasError=false;
  LoginType get loginType => _loginType;
  bool get hasError=>_hasError;
  int? get cachePin => _cachePin;

  void changeError (bool bOol){
    _hasError=bOol;
    notifyListeners();

  }

  void setCachePin(int pin){
    _cachePin=pin;
  }

  void changeLoginType(LoginType loginType) {
    _loginType = loginType;
    notifyListeners();
  }
}