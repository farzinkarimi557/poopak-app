import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:poopak_app/helpers/ScreenSize.dart';
import 'package:poopak_app/helpers/plus_and_minus_button.dart';
import 'package:poopak_app/helpers/const.dart';
import '../../../view/main.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:provider/provider.dart';

List<Widget> bedroomsAndBathrooms(BuildContext context) {
  return [
    Container(
      width: ResponsiveApp().mq.size.width,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text("اتاق",
              style: TextStyle( fontWeight: FontWeight.bold)),
          SizedBox(
            child: Text(
              "سرویس بهداشتی",
              style: TextStyle( fontWeight: FontWeight.bold),
            ),
            width: ResponsiveApp().mq.size.width / 2,
          )
        ],
      ),
    ),
    SizedBox(height: 8,),
    Container(
      width:ResponsiveApp().mq.size.width,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Container(
              width: ResponsiveApp().mq.size.width / 2,
              child: UnconstrainedBox(

                  alignment: Alignment.centerRight, child: plusAndMinusButton(context))),
          plusAndMinusButton(context)
        ],
      ),
    )
  ];
}
