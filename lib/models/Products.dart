import 'package:flutter/material.dart';


class Products {
  String title;
  String image;
  String fullDetails;
  int index=2;
  Map<String, dynamic> choose;

  Products({this.title, this.choose, this.index, this.fullDetails, this.image});

  Products.fromJson(Map<String, dynamic> parsedJson){
    title = parsedJson['title'];
    image = parsedJson['image'];
    fullDetails = parsedJson['fullDetails'];
    index = int.parse(parsedJson['index']);
    choose = parsedJson['index']['chooses'];
  }



}