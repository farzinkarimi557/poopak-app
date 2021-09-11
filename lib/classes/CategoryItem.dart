
import 'package:flutter/cupertino.dart';
import 'package:poopak_app/classes/Products.dart';

class CategoryItem{
  String title;
  String image;
  List<dynamic> products;

  CategoryItem({@required this.title,@required this.image,@required this.products});


  CategoryItem.fromJson(Map<String, dynamic> parsedJson){
    title = parsedJson['title'];
    image = parsedJson['image'];
    products = parsedJson['keys'];
  }
}