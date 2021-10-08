import 'package:flutter/material.dart';
import 'package:poopak_app/classes/address.dart';
import 'package:poopak_app/helpers/const.dart';

class User {
  String name;
  String? email;
  String? birthDay;
  Gender? gender;
  String mobile;
  UserAddress? address;
  String? uniqueId;

  User(
      {required this.name,
      this.email,
      this.birthDay,
      this.gender,
      required this.mobile,
      this.address,
      this.uniqueId});
}
