import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:poopak_app/helpers/TimePicker.dart';
import 'package:poopak_app/helpers/const.dart';
import 'package:poopak_app/main.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:provider/provider.dart';

class TimeWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var valuable = Provider.of<BuyValuableNotifier>(context, listen: false);

    return Container(
      height: ResponsiveApp().mq.size.height * 0.5,
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 12),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          bottomNavigationBar: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: nextPrevButton(
                color: Theme.of(context).accentColor,
                text: "تائید ساعت",
                textColor: Colors.white,
                onPress: () {
                  if (valuable.time.hasData() &&
                      valuable.selectedHourTime != null){
                    if(valuable.time.hour+valuable.selectedHourTime!>20)
                     { Fluttertoast.showToast(
                          msg: "ساعت باید انتخاب شود",
                          textColor: Colors.white,
                          backgroundColor: Colors.red);
                     return;
                     }

                    Navigator.pop(context);}
                  else
                    Fluttertoast.showToast(
                        msg: "ساعت باید انتخاب شود",
                        textColor: Colors.white,
                        backgroundColor: Colors.red);
                }),
          ),
          backgroundColor: Theme.of(context).backgroundColor,
          body: Column(
            children: [
              Row(
                children: [
                  Icon(
                    Icons.access_time,
                    color: Colors.black54,
                  ),
                  SizedBox(
                    height: 40,
                    width: 8,
                  ),
                  Text(
                    "ساعت",
                    style: TextStyle(color: Colors.black54),
                  ),
                ],
              ),
              FittedBox(
                child: TimePickerWidget(
                  initial: valuable.time.hasData()
                      ? valuable.time.showClock()
                      : "8:0",
                  onChange: (s) {
                    print(s);
                    valuable.time = s;
                  },
                ),
              ),
              Container(
                alignment: Alignment.topRight,
                padding: const EdgeInsets.symmetric(vertical: 10),
                child: Text(
                  'کار چند ساعت طول میکشد؟',
                  style: TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ),
              Container(
                height: 55,
                child: ListView(
                  physics: BouncingScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  children: List.generate(
                      9,
                      (index) => Selector<BuyValuableNotifier, int?>(
                            selector: (_, changeNotifier) =>
                                changeNotifier.selectedHourTime,
                            shouldRebuild: (previous, next) => next!=previous,
                            builder: (context, value, child) {
                              return timeButtonSelect(
                                  value: value,
                                  index: index + 1,
                                  type: 'hourTime',
                                  set: () =>
                                      valuable.selectedHourTime = index + 1);
                            },
                          )),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String _format(DateTime t) {
  return "${t.hour}:${t.minute}";
}
