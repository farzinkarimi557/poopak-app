import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:poopak_app/classes/CategoryItem.dart';
import 'dart:convert' as convert;

import 'package:poopak_app/classes/Products.dart';

class ProductsProvider extends ChangeNotifier {
  List<ProductItem> listProducts = [];
  List<CategoryItem> categoryItem = [];
  bool showSpinner = true;

  Future<Null> getProducts() async {
    showSpinner = true;
    http.Response response;
    try {
      response = await http.get(
          Uri.parse(
              "https://api.json-generator.com/templates/blx_FV8Ubl__/data"),
          headers: {
            "Authorization": "Bearer 71f3ii0o09eshcs49425vr8jpiz4wdlupqj9yls8"
          }).timeout(Duration(seconds: 10));
    } catch (e) {
      print(e);
      showSpinner = false;
      notifyListeners();
      return;
    }
    if (response.body != null) {
      final List<dynamic> parsed =
          convert.jsonDecode(response.body).cast<Map<String, dynamic>>();
      print(parsed.length);
      for(int i=0;i<parsed.length;i++){
        if(parsed[i]["key"]!=null)
          listProducts.add(ProductItem.fromJson(parsed[i]));
        else
          categoryItem.add(CategoryItem.fromJson(parsed[i]));
      }
//      categoryItem = parsed.map<CategoryItem>((json) {
//        if (json["catagory"]==["دسته بندی"])
//          return CategoryItem.fromJson(json);
//      }).toList();
//      listProducts = parsed.map<ProductItem>((json) {
//        if (json["key"]!=null)
//          return ProductItem.fromJson(json);
//      }).toList();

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
