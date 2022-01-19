import 'package:flutter/material.dart';
import 'package:poopak_app/helpers/const.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:provider/provider.dart';

List<Widget> workerNumber(BuildContext context) {
  var valuable = Provider.of<BuyValuableNotifier>(context, listen: false);
  if (valuable.session["تعداد خدمات دهنده"] == null) {
    valuable.validator.add("تعداد خدمات دهنده");
  }
  return [
    Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        'چه تعداد خدمات دهنده نیاز دارید؟',
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
    ),
    Container(
      height: 55,
      child: ListView(
        physics: BouncingScrollPhysics(),
        scrollDirection: Axis.horizontal,
        children: List.generate(
            3,
            (index) => Selector<BuyValuableNotifier, int?>(
                  selector: (_, changeNotifier) =>
                      changeNotifier.session["تعداد خدمات دهنده"],
                  builder: (context, value, child) {
                    return timeButtonSelect(
                      value: value,
                      index: index + 1,
                      type: 'countProf',
                      set: () {
                        valuable.validator.remove("تعداد خدمات دهنده");
                        valuable.deleteSession("تعداد خدمات دهنده");
                        return valuable.addSession(
                            "تعداد خدمات دهنده", index + 1);
                      },
                    );
                  },
                )),
      ),
    ),
  ];
}
