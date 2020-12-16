import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert' as convert;

import 'package:poopak_app/models/Products.dart';

class FetchProducts extends ChangeNotifier {
  List<Products> listProducts = [];
  bool showSpinner = true;

  Future<Null> getProducts() async {
    showSpinner=true;
    http.Response response;
    try {
      response = await http
          .get('https://jsonplaceholder.typicode.com/users')
          .timeout(Duration(seconds: 5));
    } catch (e) {
      print(e);
      showSpinner = false;
      notifyListeners();
      return;
    }
    if (response.body != null) {
      List<dynamic> x = convert.jsonDecode(response.body);

      for (int i = 0; i < x.length; i++) {
        listProducts.add(Products(
            fullDetails: x[i]['email'],
            choose: x[i]['address'],
            title: x[i]['name'],
            index: x[i]['id'],
            image:'https://www.thesupercarblog.com/wp-content/uploads/2018/11/Mclaren-675-LT-Jay-Kay-Jamiroquai-auction-01.jpg'));
      }
//
//     jsonResponse.forEach((key, value) {
//      final Products product = Products(
//          fullDetails: value['details'],
//          choose: value['address'],
//          title: value['name'],
//          index: value['id']);
//      listProducts.add(product);
//    });}

      showSpinner = false;
      notifyListeners();
      return;
    }
  }
}
