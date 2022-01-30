import 'package:flutter/material.dart';
import 'package:poopak_app/helpers/const.dart';
import '../buy_vmodel.dart';
import 'package:provider/provider.dart';

class MultiSelectItem extends StatelessWidget {
  MultiSelectItem(this.option, this.index);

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
        physics: BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
        itemBuilder: (context, index) {
          return Selector<BuyVModel, List<String>>(
            selector: (_, changeNotifier) => changeNotifier
                .session["چند گزینه ای"][buildWidget["title"]]
                .cast<String>(),
            builder: (context, value, child) {
              return _MultiSelectItemListTile(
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

class _MultiSelectItemListTile extends StatelessWidget {
  _MultiSelectItemListTile(
      {required this.title,
      required this.set,
      required this.delete,
      required this.value});

  final String title;
  final Function set;
  final Function delete;
  final List<String> value;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      margin: value.contains(title)
          ? EdgeInsets.only(bottom: 5, top: 5, right: 30, left: 30)
          : EdgeInsets.only(bottom: 6, top: 6, right: 48, left: 48),
      decoration: BoxDecoration(
        border:
        value.contains(title) ? selectedGenderBorder : unselectedGenderBorder,
        color: value.contains(title) ? Colors.deepPurple : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
      ),
      duration: Duration(milliseconds: 300),
      child: TextButton(
        child: FittedBox(
          child: Text(
            title,
            style: TextStyle(
                fontWeight: FontWeight.bold,
                color: value.contains(title) ? Colors.white : Colors.grey,
                fontSize: 12),
          ),
        ),
        onPressed: () {
          if (value.contains(title))
            delete();
          else
            set();
        },
      ),
    );
  }

  Widget nextPrevButton(
      {required Function()? onPress,
        required Color color,
        required Color textColor,
        required String text}) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
          width: double.maxFinite,
          decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.all(
                Radius.circular(10),
              ),
              border: Border.all(color: textColor)),
          child: TextButton(
            onPressed: onPress,
            child: Text(
              text,
              style: TextStyle(color: textColor),
            ),
          )),
    );

  }
}

