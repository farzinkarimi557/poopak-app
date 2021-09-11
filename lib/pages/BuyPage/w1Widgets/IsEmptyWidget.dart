import 'package:flutter/material.dart';

import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:poopak_app/helpers/const.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:provider/provider.dart';

List<Widget> IsEmptyRoomWidget(BuildContext context) {
  var valuable = Provider.of<BuyValuableNotifier>(context, listen: false);
  valuable.validator.add("isEmptyRoom");

  return [
    Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        'آیا محل شما خالی از سکونت است؟',
        style: TextStyle(fontWeight: FontWeight.bold,),
      ),
    ),
    Row(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Selector<BuyValuableNotifier, bool>(
                selector: (_, changeNotifier) => changeNotifier.isEmptyRoom,
                builder: (context, value, child) => buildingSelect(
                    value: value,
                    title: 'بله',
                    building: true,
                    outlineIcon: Icons.check_box_outline_blank,
                    icon: Icons.check_box,
                    set: () {
                      valuable.validator.remove("isEmptyRoom");

                      return valuable.isEmptyRoom = true;
                    })),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Selector<BuyValuableNotifier, bool>(
                selector: (_, changeNotifier) => changeNotifier.isEmptyRoom,
                builder: (context, value, child) {
                  return buildingSelect(
                    outlineIcon: Icons.check_box_outline_blank,
                      icon: Icons.check_box,
                      value: value,
                      title: 'خیر',
                      building: false,
                      set: () {
                        valuable.validator.remove("isEmptyRoom");

                        return valuable.isEmptyRoom = false;
                      });
                }),
          ),
        ),
      ],
    ),
  ];
}
