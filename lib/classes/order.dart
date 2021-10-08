import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

class Order {
  String type;
  String date;
  String price;
  String status;
  String key;
  String payType;
  late Position location;

  Order(
      {required this.type,
      required this.date,
      required this.price,
      required this.status,
      required this.key,
      required this.payType,
      required dynamic location}) {
    this.location = Position(
        accuracy: 0,
        altitude: 0,
        heading: 0,
        speed: 0,
        speedAccuracy: 0,
        timestamp: DateTime.now(),
        longitude: location["long"],
        latitude: location["lat"]);
  }
}
