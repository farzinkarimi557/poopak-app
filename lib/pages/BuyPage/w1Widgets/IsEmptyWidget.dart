import 'package:flutter/material.dart';
import 'package:poopak_app/helpers/const.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:provider/provider.dart';

List<Widget> IsEmptyRoomWidget(BuildContext context) {
  var valuable = Provider.of<BuyValuableNotifier>(context, listen: false);
  if (valuable.session["خالی از سکونت"] == null) {
    valuable.validator.add("خالی از سکونت");
  }
  return [
    Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        'آیا محل شما خالی از سکونت است؟',
        style: TextStyle(
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
    Row(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Selector<BuyValuableNotifier, bool?>(
                selector: (_, changeNotifier) =>
                    changeNotifier.session["خالی از سکونت"],
                builder: (context, value, child) => buildingSelect(
                    value: value,
                    title: 'بله',
                    building: true,
                    outlineIcon: Icons.check_box_outline_blank,
                    icon: Icons.check_box,
                    set: () {
                      valuable.deleteSession("خالی از سکونت");

                      valuable.validator.remove("خالی از سکونت");
                      return valuable.addSession("خالی از سکونت", true);
                    })),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Selector<BuyValuableNotifier, bool?>(
                selector: (_, changeNotifier) =>
                    changeNotifier.session["خالی از سکونت"],
                builder: (context, value, child) {
                  return buildingSelect(
                      outlineIcon: Icons.check_box_outline_blank,
                      icon: Icons.check_box,
                      value: value,
                      title: 'خیر',
                      building: false,
                      set: () {
                        valuable.deleteSession("خالی از سکونت");

                        valuable.validator.remove("خالی از سکونت");
                        return valuable.addSession("خالی از سکونت", false);
                      });
                }),
          ),
        ),
      ],
    ),
  ];
}
