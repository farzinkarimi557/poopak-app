import 'package:flutter/material.dart';
import 'package:poopak_app/classes/user.dart';

class FakeAuth {
  User user=User();

  String token;

  Future<Map<String, dynamic>> fakeMobile(String mobile) async {
    final Map<String, String> cacheUser = {'mobile': mobile};

    await Future.delayed(Duration(seconds: 2)).then((value) {});
    user.name=cacheUser['mobile'];
    return {'success': true, 'massage': 'خطا در اتصال','isLogin':true,'mobile':mobile,'pin':1234};
  }
  Future <bool> fakeSignin (stringMobile)async {
    await Future.delayed(Duration(seconds: 2)).then((value) {});
    user.name=stringMobile;
    return true;


  }
}
