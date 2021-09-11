import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';

class LittleModeSearch extends StatelessWidget {


  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey[50],
      padding: EdgeInsets.symmetric(horizontal: 20),
      height: 64,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(EvaIcons.search),
          Text("جستجو مکان"),
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Icon(EvaIcons.arrowForward),
          )
        ],
      ),
    );
  }
}
