import 'package:flutter/material.dart';

import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:poopak_app/helpers/const.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:provider/provider.dart';

List<Widget> typeTimeWidget(BuildContext context) {
  var valuable=Provider.of<BuyValuableNotifier>(context,listen: false);
  valuable.validator.add("typeTimeWidget");
  return [
    Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        'نوع خدمات کدامیک می باشد؟',
        style: TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
    Row(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(right: 32, left: 16),
            child: Selector<BuyValuableNotifier, TypeTime?>(
                selector: (_, changeNotifier) =>
                    changeNotifier.selectedTypeTime,
                builder: (context, value, child) => serviceTypeTime(
                      context: context,
                      value: value,
                      title: 'روزانه',
                      type: TypeTime.day,
                      icon: FontAwesomeIcons.solidSun,
                    )),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(left: 16, right: 16),
            child: Selector<BuyValuableNotifier, TypeTime?>(
                selector: (_, changeNotifier) =>
                    changeNotifier.selectedTypeTime,
                builder: (context, value, child) => serviceTypeTime(
                      context: context,
                      value: value,
                      title: 'شبانه',
                      type: TypeTime.night,
                      icon: FontAwesomeIcons.moon,
                    )),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(right: 16, left: 32),
            child: Selector<BuyValuableNotifier, TypeTime?>(
                selector: (_, changeNotifier) =>
                    changeNotifier.selectedTypeTime,
                builder: (context, value, child) => serviceTypeTime(
                      context: context,
                      value: value,
                      title: '24 ساعته',
                      type: TypeTime.twentyFourHour,
                      icon: EvaIcons.moreHorizontalOutline,
                    )),
          ),
        ),
      ],
    ),
  ];
}
