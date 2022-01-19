import 'package:flutter/material.dart';
import 'package:poopak_app/helpers/const.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:provider/provider.dart';

List<Widget> countOfFloors(BuildContext context) {
  var valuable = Provider.of<BuyValuableNotifier>(context, listen: false);
  if (valuable.session["تعداد طبقات"] == null) {
    valuable.validator.add("تعداد طبقات");
  }
  return [
    Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        'ساختمان شما چند طبقه است؟',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    ),
    Container(
      height: 55,
      child: ListView(
        physics: BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        children: List.generate(
            7,
            (index) => Selector<BuyValuableNotifier, int?>(
                  selector: (_, changeNotifier) =>
                      changeNotifier.session["تعداد طبقات"],
                  builder: (context, value, child) {
                    return timeButtonSelect(
                        value: value,
                        index: index + 1,
                        type: 'hourTime',
                        set: () {
                          valuable.validator.remove("تعداد طبقات");
                          print(valuable.validator);
                          valuable.deleteSession("تعداد طبقات");
                          return valuable.addSession("تعداد طبقات", index + 1);
                        });
                  },
                )),
      ),
    ),
  ];
}
