import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:poopak_app/classes/user.dart';
import 'package:poopak_app/helpers/const.dart';
import 'package:poopak_app/models/Design/AuthPopUpDesign.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserServices extends ChangeNotifier {
  User? user;

  bool _isAuthenticated = false;

  bool get isAuthenticated => _isAuthenticated;

  void changeAuth(bool auth) {
    _isAuthenticated = auth;
    notifyListeners();
  }

  Future<Map<String, dynamic>> sendPin(String mobile) async {
    final Map<String, dynamic> cacheUser = {
      'mobile': mobile,
      'returnSecureToken': true
    };
    var random = new Random();
    int number = random.nextInt(8999) + 1000;
    String message = 'کد 4 رقمی ارسال شده برای شما : ' +
        '$number' +
        '  شرکت خدماتی مروارید پوپک';
    http.Response response;
    try {
      response = await http
          .get(
            Uri.parse(
                'https://raygansms.com/SendMessageWithCode.ashx?Username=farzinkarimi&Password=1539574862&Mobile=$mobile&Message=$message/'),

          )
          .timeout(Duration(seconds: 5));
      print("${response.body}sdfjk");
    } catch (e) {
      return {'success': false, 'massage': 'خطا در اتصال'};
    }
    final int returnedMassageSendPin = jsonDecode(response.body);
    if ((response.statusCode == 200 || response.statusCode == 201) &&
        returnedMassageSendPin >= 2000) {
      var checkEnteredMobileMassage = await checkEnteredMobile(mobile);
      if (checkEnteredMobileMassage == "login") {
        return {
          "mobile":mobile,
          'success': true,
          'massage': 'موبایل معتبر',
          'isLogin': true,
          'pin': number
        };
      } else if (checkEnteredMobileMassage == "signup") {
        return {
          "mobile":mobile,
          'success': true,
          'massage': 'موبایل معتبر',
          'isLogin': false,
          'pin': number
        };
      } else {
        return {'success': false, 'message': returnedMassageSendPin.toString()};
      }
    } else {
      print(returnedMassageSendPin);
      return {'success': false, 'message': returnedMassageSendPin.toString()};
    }
  }

  Future<String> checkEnteredMobile(String mobile) async {
    http.Response response;
    try {
      response = await http.get(
          Uri.parse(
            "https://api.json-generator.com/templates/hdjD8EyVtqR8/data",
          ),
          headers: {
            "Authorization": "Bearer 71f3ii0o09eshcs49425vr8jpiz4wdlupqj9yls8"
          }).timeout(Duration(seconds: 10));
    } catch (e) {
      return "false";
    }
    final bool checkEnteredMobile = jsonDecode(response.body)[0];
    if (response.statusCode == 200 || response.statusCode == 201) {
      if (checkEnteredMobile == true) {
        return "login";
      } else {
        return "signup";
      }
    } else {
      return "false";
    }
  }

  void autoAuthenticate() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String? token = prefs.getString('token');
    if (token != null) {
      final String? mobile = prefs.getString('mobile');
      await this.requestSignIn(mobile);
    }
  }

  void logout() async {
    _isAuthenticated = false;
    user = null;
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.remove('token');
    prefs.remove('mobile');
  }

  saveInStorage({@required String? key, @required String? value}) async {
    if (key != null && value != null) {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString(key, value);
    }
  }

  Future<String> requestSignUp(User tempUser) async {
    http.Response response;
    try {
      response = await http.get(
          Uri.parse(
              "https://api.json-generator.com/templates/Cp9tr29p2gKl/data"),
          headers: {
            "Authorization": "Bearer 71f3ii0o09eshcs49425vr8jpiz4wdlupqj9yls8"
          }).timeout(Duration(seconds: 10));
    } catch (e) {
      print(e);
      return "خطا در ارسال اطلاعات";
    }
    final Map<String, dynamic> returnedMassageSignUp =
        jsonDecode(response.body);
    if (response.statusCode == 200 || response.statusCode == 201) {
      this.user = User(
          mobile: returnedMassageSignUp['mobile'].toString(),
          gender: returnedMassageSignUp['gender'] == 'man'
              ? Gender.man
              : Gender.woman,
          email: returnedMassageSignUp['email'],
          birthDay: returnedMassageSignUp['birthday'],
          name: returnedMassageSignUp['name']);
      saveInStorage(key: "token", value: returnedMassageSignUp['idToken']);
      saveInStorage(key: "mobile", value: user!.mobile);

      this.changeAuth(true);
      return "success";
    } else {
      return "خطا در ارسال اطلاعات";
    }
  }

  Future<String?> requestSignIn(String? mobile) async {
    http.Response response;
//  todo camyar
    try {
      response = await http.get(
          Uri.parse(
              "https://api.json-generator.com/templates/Cp9tr29p2gKl/data"),
          headers: {
            "Authorization": "Bearer 71f3ii0o09eshcs49425vr8jpiz4wdlupqj9yls8"
          }).timeout(Duration(seconds: 10));
    } catch (e) {
      print(e);
      return "خطا در ارسال اطلاعات";
    }
    final Map<String, dynamic> returnedMassageSignIn =
        jsonDecode(response.body);
    if (response.statusCode == 200 || response.statusCode == 201) {
      this.user = User(
          mobile: returnedMassageSignIn['mobile'].toString(),
          gender: returnedMassageSignIn['gender'] == 'man'
              ? Gender.man
              : Gender.woman,
          email: returnedMassageSignIn['email'],
          birthDay: returnedMassageSignIn['birthday'],
          name: returnedMassageSignIn['name']);
      saveInStorage(key: "token", value: returnedMassageSignIn['idToken']);
      saveInStorage(
          key: "mobile", value: returnedMassageSignIn['mobile'].toString());
      this.changeAuth(true);
      return "success";
    } else {
      return "خطا در ارسال اطلاعات";
    }
  }
}
//selected product
