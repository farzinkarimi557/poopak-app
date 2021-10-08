import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:poopak_app/classes/order.dart';
import 'package:dio/dio.dart';

class OrdersProvider extends ChangeNotifier {
  List<Order> _orders = [];
  bool? showSpinner;
  List<Order> get orders => _orders;

  set orders(List<Order> order) {
    _orders = orders;
    notifyListeners();
  }

  Order? indexOfOrder(int index) {
    try {
      return _orders[index];
    } catch (e) {
      print("bad index $e");
      return null;
    }
  }

  bool setNewOrder(Order order) {
    try {
      _orders.add(order);
      notifyListeners();
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<List<Order>> loadOrders() async {
    print("load called");
    var response;

    try {
      response = await Dio()
          .get(
              "https://www.json-generator.com/api/json/get/bTvjJnZXCa?indent=2")
          .timeout(Duration(seconds: 10));
    } catch (e) {
      print(e);
    }
    List<dynamic> x = response.data;
    for (int i=0;i<x.length;i++) {

        _orders.add(Order(
            date: x[i]["date"],
            key: x[i]["key"],
            location: x[i]["location"],
            payType: x[i]["payType"],
            price: x[i]["price"],
            status: x[i]["status"],
            type: x[i]["type"]));

      }

    notifyListeners();
    return _orders;

  }
}
