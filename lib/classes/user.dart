import 'package:flutter/material.dart';
import 'package:poopak_app/classes/address.dart';
import 'package:poopak_app/helpers/const.dart';

class User {
  String name;
  String email;
  String birthDay;
  Gender gender;
  String mobile;

  User(
      {String name,
      String email,
      String birthDay,
      Gender gender,
      int mobile,
      UserAddress address,
      String uniqueId}) {
    this.name = name;
    this.email = email;
    this.birthDay = birthDay;
    this.gender = gender;
    this.mobile = mobile.toString();
  }
}
