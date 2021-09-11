import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

class Order {
  String type;
  String date;
  String price;
  String status;
  String key;
  String payType;
  Position location;

  Order({String type, String date, int price, String status, String key,
      String payType, dynamic location}) {
    this.type = type;
    this.date = date;
    this.price = price.toString();
    this.status = status;
    this.key = key;
    this.payType = payType;
    this.location =
        Position(longitude: location["long"], latitude: location["lat"]);
  }
}
