import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:poopak_app/classes/city.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'dart:convert' as convert;

class CityProvider extends ChangeNotifier {
  List<City>? city;

  City _selectedCity = City(name: "مریوان", data: 8623);

  //getter
  City get selectedCity => _selectedCity;

  //setter
  set selectedCity(City newCity) {
    _selectedCity = newCity;
    saveCity(newCity.name);
    notifyListeners();
  }

  Future<void> getCities() async {
    http.Response response;

    try {
      response = await http.post(
          Uri.parse(
            "https://api.json-generator.com/templates/diLBNqJp2dNn/data",
          ),
          headers: {
            "Accept": "application/json",
            "Authorization": "Bearer 71f3ii0o09eshcs49425vr8jpiz4wdlupqj9yls8"
          }).timeout(Duration(seconds: 10));
    } catch (e) {
      print(e);
      notifyListeners();
      return ;
    }
    if (response.body.isNotEmpty) {
      final parsedCities =
          convert.jsonDecode(response.body).cast<Map<String, dynamic>>();
      city = parsedCities.map<City>((json) => City.fromJson(json)).toList();

//
//     jsonResponse.forEach((key, value) {
//      final Products product = Products(
//          fullDetails: value['details'],
//          choose: value['address'],
//          title: value['name'],
//          index: value['id']);
//      listProducts.add(product);
//    });}
      notifyListeners();
      return;
    }
  }

  saveCity(String city) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('city', city);
  }

  Future<void> getSelectedCity() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? prefCity = prefs.getString('city');
    if (city != null) {
      _selectedCity = city!.firstWhere((element) => element.name == prefCity);
    } else {
      selectedCity = City(name: "مریوان", data: 8623);
    }
  }
}
