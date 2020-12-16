import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:poopak_app/helpers/const.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:provider/provider.dart';


List<Widget> GenderWidget(){return[Padding(
  padding: const EdgeInsets.symmetric(vertical: 10),
  child: Text(
    'خدمات دهنده شما آقا باشد یا خانم؟',
    style:
    TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
  ),
),
  Row(
    children: [
      Expanded(
        child: Padding(
          padding: const EdgeInsets.only(right: 32, left: 16),
          child: Selector<BuyValuableNotifier, Gender>(
              selector: (_, changeNotifier) =>
              changeNotifier.selectedGender,
              builder: (context, value, child) => genderSelect(
                context: context,
                value: value,
                title: 'آقا',
                gender: Gender.man,
                icon: FontAwesomeIcons.mars,
              )),
        ),
      ),
      Expanded(
        child: Padding(
          padding: const EdgeInsets.only(left: 16, right: 16),
          child: Selector<BuyValuableNotifier, Gender>(
              selector: (_, changeNotifier) =>
              changeNotifier.selectedGender,
              builder: (context, value, child) => genderSelect(
                context: context,
                value: value,
                title: 'خانم',
                gender: Gender.woman,
                icon: FontAwesomeIcons.venus,
              )),
        ),
      ),
      Expanded(
        child: Padding(
          padding: const EdgeInsets.only(right: 16, left: 32),
          child: Selector<BuyValuableNotifier, Gender>(
              selector: (_, changeNotifier) =>
              changeNotifier.selectedGender,
              builder: (context, value, child) => genderSelect(
                context: context,
                value: value,
                title: 'فرقی نمیکند',
                gender: null,
                icon: EvaIcons.moreHorizotnalOutline,
              )),
        ),
      ),
    ],
  ),];}