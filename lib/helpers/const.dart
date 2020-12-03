import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

 enum auth { signIn, signUp }
 enum Gender {man , woman}



final spinkit = SpinKitFadingCube(
  color: Colors.white,
  size: 50.0,
);
final selectedGenderBorder= Border.all(
color: Colors.deepPurple, width: 2);

final unselectedGenderBorder = Border.all(color: Colors.grey,width: 2);