import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

 enum auth { signIn, signUp }
 enum Gender {man , woman}
BoxDecoration get pinPutDecoration {
  return  BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(15),
      border: Border.all(color: Colors.grey));
}

final spinkit = SpinKitFadingCube(
  color: Colors.white,
  size: 50.0,
);