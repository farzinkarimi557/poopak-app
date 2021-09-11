import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:persian_datetime_picker/persian_datetime_picker.dart';
import 'package:poopak_app/classes/Time.dart';
import 'package:poopak_app/helpers/ScreenSize.dart';
import 'package:poopak_app/helpers/monthNumberToString.dart';
import 'package:poopak_app/helpers/selectDate.dart';
import 'package:poopak_app/main.dart';
import 'package:poopak_app/pages/BuyPage/w1Widgets/TimeWidget.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:provider/provider.dart';

class DateAndTimeWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var valuable = Provider.of<BuyValuableNotifier>(context, listen: false);
    return Padding(
      padding: const EdgeInsets.only(left: 12),
      child: Column(
        children: [
          ListTile(
            onTap: () => showCupertinoModalBottomSheet(
              bounce: true,
              enableDrag: true,
              context: context,
              builder: (context) => ChangeNotifierProvider.value(
                value: valuable,
                child: selectDate(),
              ),
              topRadius: Radius.circular(20),
              barrierColor: Colors.black12,
            ),
            title: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "تاریخ سرویس",
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
            ),
            subtitle: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: Icon(
                    FontAwesomeIcons.calendar,
                    color: Colors.black54,
                  ),
                ),
                Consumer<BuyValuableNotifier>(
                  builder: (_, value, __) => value.dateTime.isNotEmpty
                      ? Wrap(
                          runSpacing: 8,
                          spacing: 12,
                          children: List.generate(
                            valuable.dateTime.length,
                            (index) {
                              return valuable.dateTime[index] != ""
                                  ? Column(
                                      children: <Widget>[
                                        Chip(
                                          label: Text(
                                            valuable.dateTime[index],
                                            style:
                                                TextStyle(color: Colors.black),
                                          ),
                                        ),
                                      ],
                                    )
                                  : Container();
                            },
                          ),
                        )
                      : Text(
                          "تاریخ مورد نظر را انتخاب کنید",
                          style: TextStyle(color: Colors.black),
                        ),
                ),
              ],
            ),
            trailing: Icon(Icons.keyboard_arrow_down),
          ),
          Divider(),
          ListTile(
            onTap: () {
              showCupertinoModalBottomSheet(
                context: context,
                builder: (context) => ChangeNotifierProvider.value(
                  value: valuable,
                  child: TimeWidget(),
                ),
                topRadius: Radius.circular(20),
                barrierColor: Colors.black12,
              );
            },
            title: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                "ساعت در دسترس سرویس",
                style: TextStyle(color: Colors.grey, fontSize: 14),
              ),
            ),
            subtitle: Row(
              children: [
                Icon(
                  FontAwesomeIcons.clock,
                  color: Colors.black54,
                ),
                SizedBox(
                  width: 12,
                ),
                Selector<BuyValuableNotifier, int>(
                  selector: (_, v) => v.selectedHourTime,
                  builder: (context, value, child) =>
                      Selector<BuyValuableNotifier, Clock>(

                    shouldRebuild: (previous, next) {
                      if (previous.hour != next.hour ||
                          previous.minute != next.minute)
                        return true;
                      else
                        return false;
                    },
                    selector: (_, va) => va.time,
                    builder: (context, _, child) {
                      return valuable?.time?.hasData() ?? false
                          ? Text(
                              "${valuable.time.showClock()} تا ${valuable.time.showClock(hour: valuable.selectedHourTime ?? 0)}",
                              style: TextStyle(color: Colors.black),
                            )
                          : Text(
                              "ساعت مورد نظر را انتخاب کنید",
                              style: TextStyle(color: Colors.black),
                            );
                    },
                  ),
                )
              ],
            ),
            trailing: Icon(Icons.keyboard_arrow_down),
          ),
        ],
      ),
    );
  }
}
