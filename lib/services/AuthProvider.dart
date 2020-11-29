import 'dart:convert';
import 'dart:math';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:poopak_app/classes/user.dart';
import 'package:poopak_app/helpers/const.dart';
import 'package:poopak_app/models/Design/AuthPopUpDesign.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserServices extends ChangeNotifier {
  User user = User(
      name: 'فرزین کریمی',
      birthDay: '15/11/78',
      email: 'farzinkarimi78@gmail.com',
      gender: Gender.man,
      mobile: '09360142792');
  String token;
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
        'https://raygansms.com/SendMessageWithCode.ashx?Username=farzinkarimi&Password=1539574862&Mobile=$mobile&Message=$message',
      )
          .timeout(Duration(seconds: 5));
//      print(response.body);
    } catch (e) {
      return {'success': false, 'massage': 'خطا در اتصال'};
    }
    final int returnedMassageSignIn = jsonDecode(response.body);
    if ((response.statusCode == 200 || response.statusCode == 201) &&
        returnedMassageSignIn >= 2000) {
      //todo camyar
      return {
        'success': true,
        'massage': 'موبایل معتبر',
        'isLogin': true,
        'pin': number
      };
    } else {
      print(returnedMassageSignIn);
//      http.Response isLogin=await http.get('url');
      return {'success': false, 'message': returnedMassageSignIn.toString()};
    }
  }

  Future<bool> requastSignIn(String mobile) async {
    var response;
    try {
      response = await http
          .get(
        'url',
      )
          .timeout(Duration(seconds: 5));
    } catch (e) {
      return false;
    }
    final Map<String, dynamic> returnedMassageSignIn =
    jsonDecode(response.body);
    if (response.statusCode == 200 || response.statusCode == 201) {
      this.user = User(
          mobile: returnedMassageSignIn['mobile'],
          gender: returnedMassageSignIn['gender'] == 'man'
              ? Gender.man
              : Gender.woman,
          email: returnedMassageSignIn['email'],
          birthDay: returnedMassageSignIn['birthday'],
          name: returnedMassageSignIn['name']);
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      saveToken(returnedMassageSignIn['idToken']);
      prefs.setString('mobile', returnedMassageSignIn['mobile']);
      this.changeAuth(true);
    }
    else {
      return false;
    }
  }

  void autoAuthenticate() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    final String token = prefs.getString('token');
    if (token != null) {
      final String mobile = prefs.getString('mobile');
      await this.requastSignIn(mobile);
    }
  }

  void logout() async {
    _isAuthenticated = false;
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.remove('token');
    prefs.remove('mobile');
  }

  saveToken(String token) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('token', token);
  }
}


//todo List<Orders> order =[];
//selected product
//sign in
//sign up
//save token
//auto login
//logout


