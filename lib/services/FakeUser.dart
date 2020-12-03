
import 'dart:convert';
import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:http/http.dart'as http;

class FakeUser extends ChangeNotifier{
  String name;
  int id;
  String email;
  bool _loading=false;
  bool get loading=>_loading;
  void setLoading(bool newBool){
    _loading=newBool;
    notifyListeners();
  }

  FakeUser({this.name, this.id, this.email});

  Future<List> getSuggestions(String query) async {
if(query.length<4){

  return null;
}
    await Future.delayed(Duration(seconds: 1));







    var response=await http.get('https://jsonplaceholder.typicode.com/users');
    print(response.body);
    return List.generate(3, (index) {
      return {'name': query + index.toString(), 'price': Random().nextInt(100)};
    });
  }


  factory FakeUser.fromJson(Map<String, dynamic> parsedJson) {
    return FakeUser(
        id: parsedJson['id'],
        email: parsedJson['email'],
        name: parsedJson['name']);
  }

}
