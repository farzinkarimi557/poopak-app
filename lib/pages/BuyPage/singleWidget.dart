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

            return Selector<BuyValuableNotifier, String?>(
              selector: (_, changeNotifier) =>
                  changeNotifier.singleWidget[buildWidget['title']],
              builder: (context, value, child) {
                return singleWidgetListTile(
                    title: choose[index],

                    value: valuable.singleWidget[buildWidget['title']]!,
                    set: () {
                      valuable.validator.remove("listTile");

                      valuable.singleWidgetSet(choose[index],buildWidget['title']);
                    }, delete: () {
                  valuable.validator.add("listTile");

                  valuable.singleWidgetDelete(buildWidget['title']);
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

