import 'package:flutter/material.dart';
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
      child: ListView.builder(
        shrinkWrap: true,
        physics: BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
        itemBuilder: (context, index) {
          return Selector<BuyValuableNotifier, List<String>>(
            selector: (_, changeNotifier) => changeNotifier
                .session["چند گزینه ای"][buildWidget["title"]]
                .cast<String>(),
            builder: (context, value, child) {
              return multiWidgetListTile(
                  title: choose[index],
                  value: value,
                  set: () {
                    if (valuable.validator.any((element) =>
                        element == "چند گزینه ای ${buildWidget["title"]}"))
                      valuable.validator
                          .remove("چند گزینه ای ${buildWidget["title"]}");
                    return valuable.addSession("چند گزینه ای", {
                      buildWidget["title"]: [...value, choose[index]]
                    });
                  },
                  delete: () {
                    if (!valuable.validator.any((element) =>
                        element == "چند گزینه ای ${buildWidget["title"]}"))
                      valuable.validator
                          .add("چند گزینه ای ${buildWidget["title"]}");
                    return valuable.deleteSessionMultiSelectListTile(
                        "چند گزینه ای", buildWidget["title"], choose[index]);
                  });
            },
          );
        },
        itemCount: choose.length,
      ),
    );
  }
}
