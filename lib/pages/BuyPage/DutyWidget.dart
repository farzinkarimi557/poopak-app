import 'package:flutter/material.dart';
import 'package:poopak_app/helpers/const.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:provider/provider.dart';


List<Widget> DutyWidget(){
  return[Padding(
    padding: const EdgeInsets.symmetric(vertical: 10),
    child: Text(
      'کار چند ساعت طول میکشد؟',
      style:
      TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
    ),
  ),
    Container(
      height: 55,
      child: ListView(
        physics: BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        children: List.generate(
            9,
                (index) => Selector<BuyValuableNotifier, int>(
              selector: (_, changeNotifier) =>
              changeNotifier.selectedHourTime,
              builder: (context, value, child) {
                return timeButtonSelect(
                    value: value,
                    index: index,
                    context: context,
                    type: 'hourTime');
              },
            )),
      ),
    ),
    Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        'چه تعداد خدمات دهنده نیاز دارید؟',
        style:
        TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
    ),
    Container(
      height: 55,
      child: ListView(
        physics: BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        children: List.generate(
            3,
                (index) => Selector<BuyValuableNotifier, int>(
              selector: (_, changeNotifier) =>
              changeNotifier.selectedCountOfProf,
              builder: (context, value, child) {
                return timeButtonSelect(
                    value: value,
                    index: index,
                    context: context,
                    type: 'countProf');
              },
            )),
      ),
    ),];

}