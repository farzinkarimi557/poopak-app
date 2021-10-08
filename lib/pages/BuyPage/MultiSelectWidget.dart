import 'package:flutter/material.dart';
import 'package:poopak_app/helpers/ScreenSize.dart';
import 'package:poopak_app/helpers/const.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:provider/provider.dart';

class MultiSelectWidget extends StatelessWidget {
  MultiSelectWidget(this.option, this.index);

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
        child: Container(

          child: ListView.builder(
            shrinkWrap: true,
            physics:
                BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
            itemBuilder: (context, index) {
              return Selector<BuyValuableNotifier, int>(
                selector: (_, changeNotifier) => changeNotifier
                    .multiSelectWidget[buildWidget['title']]!.length,
                builder: (context, value, child) {
                  return multiWidgetListTile(
                      title: choose[index],
                      value: valuable.multiSelectWidget[buildWidget['title']]!,
                      set: () {
                        valuable.validator.remove("listTile");
                        valuable.multiSelectWidgetSet(
                            choose[index], buildWidget['title']);
                      },
                      delete: () {
                        valuable.validator.add("listTile");

                        valuable.multiSelectWidgetDelete(
                            choose[index], buildWidget['title']);
                      });
                },
              );
            },
            itemCount: choose.length,
          ),
        ),
      ),
    );
  }
}
