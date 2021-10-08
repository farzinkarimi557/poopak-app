import 'package:flutter/material.dart';


import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:poopak_app/helpers/const.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:provider/provider.dart';


List<Widget> GenderWidgetCustomer(BuildContext context){
  var valuable=Provider.of<BuyValuableNotifier>(context,listen: false);
valuable.validator.add("genderWidgetCustomer");
  return[Padding(
  padding: const EdgeInsets.symmetric(vertical: 10),
  child: Text(
    'جنسیت بیمار کدامیک میباشد؟',
    style:
    TextStyle(fontWeight: FontWeight.bold,),
  ),
),
  Row(
    children: [
      Expanded(
        child: Padding(
          padding: const EdgeInsets.only(right: 32, left: 16),
          child: Selector<BuyValuableNotifier, Gender?>(
              selector: (_, changeNotifier) =>
              changeNotifier.selectedGenderCustomer,
              builder: (context, value, child) {

                return genderSelectCustomer(

                value: value,
                title: 'آقا',
                gender: Gender.man,
                icon: FontAwesomeIcons.mars,
                set: (){
                  valuable.validator.remove("genderWidgetCustomer");
                  return valuable.selectedGenderCustomer=Gender.man;
                }
              );
              }),
        ),
      ),
      Expanded(
        child: Padding(
          padding: const EdgeInsets.only(left: 16, right: 16),
          child: Selector<BuyValuableNotifier, Gender?>(
              selector: (_, changeNotifier) =>
              changeNotifier.selectedGenderCustomer,
              builder: (context, value, child) {

                return genderSelectCustomer(
                value: value,
                title: 'خانم',
                gender: Gender.woman,
                icon: FontAwesomeIcons.venus,
                set: (){
                  valuable.validator.remove("genderWidgetCustomer");

                  return valuable.selectedGenderCustomer=Gender.woman;
                }
              );
              }),
        ),
      ),

    ],
  ),];}