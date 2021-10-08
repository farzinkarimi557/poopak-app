import 'dart:convert';
import 'package:latlong2/latlong.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter/cupertino.dart';
import 'package:poopak_app/classes/address.dart';
import 'package:http/http.dart' as http;

class AddressProvider extends ChangeNotifier {
  List<UserAddress> _address=[];

  List<UserAddress> get address => _address;

  set address(List<UserAddress> s) {
    _address = s;
    notifyListeners();
  }

  void addNewAddress(UserAddress address) {
    _address.add(address);
    notifyListeners();
  }

  void deleteAddress(UserAddress address) {
    _address.remove(address);
    notifyListeners();
  }

  void deleteAddressIndex(int index) {
    _address.removeAt(index);
    notifyListeners();
  }

  UserAddress? getSingleAddress(int index) {
    try {
      return _address[index];
    } catch (e) {
      print(e);
      return null;
    }
  }

  Future<bool> getUserAdresses() async {
    http.Response response;
    try {
      response = await http
          .get(
            Uri.parse(
                "https://api.json-generator.com/templates/rasrOAKsrU4E/data"),
          headers: {
            "Authorization": "Bearer 71f3ii0o09eshcs49425vr8jpiz4wdlupqj9yls8"
          }
          )
          .timeout(Duration(seconds: 5));
    } catch (e) {
      print(e);
      return false;
    }
    final List<dynamic> tempAddresses = jsonDecode(response.body);
    if (response.statusCode == 200 || response.statusCode == 201) {
      for (Map<String, dynamic> singleAddresses in tempAddresses) {
        _address.add(
          UserAddress(
            provinceCity: singleAddresses["provinceCity"],
            addressEntered: singleAddresses["address"],
            name: singleAddresses["name"],
            latLng: LatLng(singleAddresses["lat"], singleAddresses["lng"]),
          ),
        );
      }
      return true;
    } else {
      return false;
    }
  }
}
