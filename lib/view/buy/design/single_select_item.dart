import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:poopak_app/helpers/const.dart';
import '../buy_vmodel.dart';
import 'package:provider/provider.dart';

class SingleSelectItem extends StatelessWidget {
  SingleSelectItem(this.option, this.index);

  final Iterable<dynamic> option;
  final int index;

  @override
  Widget build(BuildContext context) {
    var valuable = Provider.of<BuyVModel>(context, listen: false);
    Map<String, dynamic> buildWidget = option.toList()[index];

    List<dynamic> choose = buildWidget['choose'];
    return Directionality(
      textDirection: TextDirection.rtl,
      child: ListView.builder(
        shrinkWrap: true,
        physics:
            BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
        itemBuilder: (context, index) {
          return Selector<BuyVModel, String>(
            selector: (_, changeNotifier) =>
                changeNotifier.session["تک گزینه ای"][buildWidget["title"]],
            builder: (context, value, child) {
              return _SingleSelectItemListTile(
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
                    return valuable.deleteSessionSingleSelectListTile(
                        "تک گزینه ای", buildWidget["title"]);
                  });
            },
          );
        },
        itemCount: choose.length,
      ),
    );
  }
}

class _SingleSelectItemListTile extends StatelessWidget {
  _SingleSelectItemListTile(
      {required this.value,
      required this.title,
      required this.delete,
      required this.set});

  final String value;
  final String title;
  final Function set;
  final Function delete;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      margin: value == title
          ? EdgeInsets.only(bottom: 5, top: 5, right: 20, left: 20)
          : EdgeInsets.only(bottom: 6, top: 6, right: 36, left: 36),
      decoration: BoxDecoration(
        border: value == title ? selectedGenderBorder : unselectedGenderBorder,
        color: value == title ? Colors.deepPurple : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      duration: Duration(milliseconds: 300),
      child: TextButton(
        child: FittedBox(
          child: Text(
            title,
            style: TextStyle(
                fontWeight: FontWeight.bold,
                color: value == title ? Colors.white : Colors.grey,
                fontSize: 12),
          ),
        ),
        onPressed: () {
          if (value == title)
            delete();
          else
            set();
        },
      ),
    );
  }
}
