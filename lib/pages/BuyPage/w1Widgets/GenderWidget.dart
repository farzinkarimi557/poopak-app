import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:poopak_app/helpers/const.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:provider/provider.dart';

List<Widget> GenderWidget(BuildContext context) {
  var valuable = Provider.of<BuyValuableNotifier>(context, listen: false);
  if (valuable.session["جنسیت"] == null) {
    valuable.validator.add("جنسیت");
    valuable.session["جنسیت"]="";
  }
  return [
    Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        'خدمات دهنده شما آقا باشد یا خانم؟',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    ),
    Row(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(right: 32, left: 16),
            child: Selector<BuyValuableNotifier, String>(
                selector: (_, changeNotifier) =>
                    changeNotifier.session["جنسیت"],
                builder: (context, value, child) => genderSelect(
                    value: value,
                    title: 'آقا',
                    icon: FontAwesomeIcons.mars,
                    set: () {
                      valuable.validator.remove("جنسیت");

                      valuable.deleteSession("جنسیت");

                      return valuable.addSession("جنسیت", "آقا");
                    })),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(left: 16, right: 16),
            child: Selector<BuyValuableNotifier, String>(
              selector: (_, changeNotifier) => changeNotifier.session["جنسیت"],
              builder: (context, value, child) => genderSelect(
                value: value,
                title: 'خانم',
                icon: FontAwesomeIcons.venus,
                set: () {
                  valuable.validator.remove("جنسیت");

                  valuable.deleteSession("جنسیت");

                  return valuable.addSession("جنسیت", "خانم");
                },
              ),
            ),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(right: 16, left: 32),
            child: Selector<BuyValuableNotifier, String>(
              selector: (_, changeNotifier) => changeNotifier.session["جنسیت"],
              builder: (context, value, child) => genderSelect(
                value: value,
                title: 'فرقی نمیکند',
                icon: EvaIcons.moreHorizontalOutline,
                set: () {
                  valuable.validator.remove("جنسیت");

                  valuable.deleteSession("جنسیت");

                  return valuable.addSession("جنسیت", "فرقی نمیکند");
                },
              ),
            ),
          ),
        ),
      ],
    ),
  ];
}
