import 'dart:convert';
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
  bool IsAuthenticated = false;

  Future<Map<String, dynamic>> sendPin(String mobile) async {
    final Map<String, dynamic> cacheUser = {
      'mobile': mobile,
      'returnSecureToken': true
    };
    http.Response response;
    try {
      response = await http
          .get(
            'https://raygansms.com/SendMessageWithCode.ashx?Username=farzinkarimi&Password=1539574862&Mobile=09360142792&Message=Your Code is : 123456',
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
      return {'success': true, 'massage': 'موبایل معتبر','isLogin':true};
    } else {
      print(returnedMassageSignIn);
//      http.Response isLogin=await http.get('url');
      return {'success': false, 'message': returnedMassageSignIn.toString(),'isLogin':true};
    }
  }

  Future<Map<String, dynamic>> signup(String mobile) async {
    final Map<String, dynamic> cacheUser = {
      'mobile': mobile,
      'returnSecureToken': true
    };

    http.Response response;
    try {
      response = await http.post(
          'https://identitytoolkit.googleapis.com/v1/accounts:signUp?key=AIzaSyD8v96gQS2flEzs1w1SjALjBd0U-K9_foE',
          body: jsonEncode(user),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(Duration(seconds: 10));
//      print(response.body);
    } catch (e) {
      return {'success': false, 'massage': 'time out called'};
    }
    final Map<String, dynamic> returnedMassage = jsonDecode(response.body);
    if (response.statusCode == 200 || response.statusCode == 201) {
      print(response.body);

      this.user.mobile = returnedMassage['mobile'];
      token = returnedMassage['idToken'];
      return {'success': true, 'massage': 'auth seccessid'};
    } else {
      print(returnedMassage['error']['message']);
      return {
        'success': false,
        'message': returnedMassage['error']['message'].toString()
      };
    }
  }

  Future<Map<String, dynamic>> signIn(String mobile, String pin) async {
    final Map<String, dynamic> cacheUser = {
      'mobile': mobile,
      'pin': pin,
      'returnSecureToken': true
    };

    http.Response response;
    try {
      response = await http.post(
          'https://identitytoolkit.googleapis.com/v1/accounts:signInWithPassword?key=AIzaSyD8v96gQS2flEzs1w1SjALjBd0U-K9_foE',
          body: jsonEncode(user),
          headers: {
            'Content-Type': 'application/json'
          }).timeout(Duration(seconds: 10));
      print(response.body);
    } catch (e) {
      return {'success': false, 'massage': 'time out called'};
    }
    final Map<String, dynamic> returnedMassage = jsonDecode(response.body);
    if (response.statusCode == 200 || response.statusCode == 201) {
      this.user.mobile = returnedMassage['mobile'];
      this.token = returnedMassage['idToken'];
      await saveApiKey(this.token);
      return {'success': true, 'massage': 'signIn successed'};
    } else {
      return {
        'success': false,
        'message': returnedMassage['error']['message'].toString()
      };
    }
  }

  saveApiKey(String api_key) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString('API_Token', api_key);
  }

//todo List<Orders> order =[];
//selected product
//sign in
//sign up
//save token
//auto login
//logout

}
