import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:poopak_app/helpers/const.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:provider/provider.dart';

class SingleWidget extends StatelessWidget {
  SingleWidget(this.option, this.index);

  final Iterable<dynamic> option;
  final int index;

  @override
  Widget build(BuildContext context) {
    var valuable = Provider.of<BuyValuableNotifier>(context, listen: false);
    Map<String, dynamic> buildWidget = option.toList()[index];

    List<dynamic> choose = buildWidget['choose'];
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        child: ListView.builder(
          shrinkWrap: true,
          physics:
              BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
          itemBuilder: (context, index) {
            return Selector<BuyValuableNotifier, String>(
              selector: (_, changeNotifier) =>
                  changeNotifier.session["تک گزینه ای"][buildWidget["title"]],
              builder: (context, value, child) {
                return singleWidgetListTile(
                    title: choose[index],
                    value: value,
                    set: () {
                      if (valuable.validator.any((element) =>
                          element == "تک گزینه ای ${buildWidget["title"]}"))
                        valuable.validator
                            .remove("تک گزینه ای ${buildWidget["title"]}");
                      return valuable.addSession(
                          "تک گزینه ای", {buildWidget["title"]: choose[index]});
                    },
                    delete: () {
                      if (!valuable.validator.any((element) =>
                      element == "تک گزینه ای ${buildWidget["title"]}"))
                        valuable.validator
                            .add("تک گزینه ای ${buildWidget["title"]}");
                      return valuable.deleteSessionSingleSelectListTile("تک گزینه ای", buildWidget["title"]);
                    });
              },
            );
          },
          itemCount: choose.length,
        ),
      ),
    );
  }
}
