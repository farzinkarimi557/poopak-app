import 'package:flutter/cupertino.dart';

class ProductItem {
  String title;
  String image;
  String fullDetails;
  int index = 2;
  int key;
  List<dynamic> option;
  List<dynamic> category;

  ProductItem(
      {@required this.title,
      @required this.option,
      @required this.index,
      @required this.fullDetails,
      @required this.image,
      @required this.category,
      @required this.key});

  ProductItem.fromJson(Map<String, dynamic> parsedJson) {
    category = parsedJson['catagory'];
    title = parsedJson['title'];
    image = parsedJson['image'];
    key = parsedJson["key"] as int;
    fullDetails = parsedJson['fullDetails'];
    index = int.parse(parsedJson['index']);
    option = parsedJson['options'];
  }
}
