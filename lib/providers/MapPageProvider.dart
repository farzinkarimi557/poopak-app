import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:http/http.dart' as http;
import 'dart:convert' as convert;

class MapPageProvider extends ChangeNotifier {
  MapController controller = MapController();
  bool _gettingLocation = false;
  bool _verifyingLocation=false;


  bool get verifyingLocation=>_verifyingLocation;
  bool get gettingLocation=>_gettingLocation;


  set gettingLocation(bool b) {
    _gettingLocation = b;
    notifyListeners();
  }
  set verifyingLocation(bool b) {
    _verifyingLocation = b;
    notifyListeners();
  }
  Future<bool> verifyLocation(int currentCity) async {
    http.Response response;
    String api =
        "eyJ0eXAiOiJKV1QiLCJhbGciOiJSUzI1NiIsImp0aSI6Ijk2ZDQyNTk4ZjI1YjllYzcwZjNhZjU0MmUxMWQ1MDVjZDNjYjMxY2ZiNDUzOTM2MDIyMzZmMTM2NzhiMTY1NmNkOWE1ZmMyN2ExOTgyZDYxIn0.eyJhdWQiOiIxMTcyNiIsImp0aSI6Ijk2ZDQyNTk4ZjI1YjllYzcwZjNhZjU0MmUxMWQ1MDVjZDNjYjMxY2ZiNDUzOTM2MDIyMzZmMTM2NzhiMTY1NmNkOWE1ZmMyN2ExOTgyZDYxIiwiaWF0IjoxNjEzODI0ODYyLCJuYmYiOjE2MTM4MjQ4NjIsImV4cCI6MTYxNDk0ODA2Miwic3ViIjoiIiwic2NvcGVzIjpbImJhc2ljIl19.ZoWkYkwAt4O_x3uRFAiR1Zzf2NH9B-i7pacHjrJRTd1w7v55ZWjTQ9uc7V5KAj1eajEopS3mNn4qm8O9uolIfyo-B32h3WJ0qeW6-MlqOIQBj18rtzPYTxlL8DaEwBmZx26Vc8dxNtfJwX9k2UwlehCV2BiHrbW1LqO23STTouS5kiTZMFSTAHGfu7C2U5uRrOE1xp2qouUs8D5KivLI9Aa62eD8rMJ4upIaPN65VnD1WeAZh1woXwsuUQp797tIndLNMMGvpMY3G5otsSMNX7bW3BPTVr9RSiT-G9W_NZ3Tx8sJFthBMhmrL69MxWwkbdA5axtoIKeNQinu4oUh6w";

    try {
      response = await http.get(
          Uri.parse('https://map.ir/geofence/boundaries?lat=${controller.center.latitude}&lon=${controller.center.longitude}'),
          headers: {
            "x-api-Key": "$api",
          }).timeout(Duration(seconds: 5));
    } catch (e) {
      print(e);

      notifyListeners();
      return false;
    }
    if (response.statusCode ==200||response.statusCode==201) {
      Map<String,dynamic> value=convert.jsonDecode(response.body);
      if(value["value"][0]["id"]==currentCity){

        notifyListeners();
        return true;
      }


    }

    return false;
  }
}
