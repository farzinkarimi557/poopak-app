import 'package:flutter/material.dart';
import 'package:location/location.dart';

class Order {
  String type;
  String date;
  String price;
  String status;
  String key;
  String payType;
  late LocationData location;

  Order({required this.type,
    required this.date,
    required this.price,
    required this.status,
    required this.key,
    required this.payType,
    required dynamic location}) {
    this.location = LocationData.fromMap(location);
  }
}
