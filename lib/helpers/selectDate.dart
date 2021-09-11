import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:persian_datepicker/persian_datepicker.dart';
import 'package:persian_datetime_picker/persian_datetime_picker.dart';
import 'package:poopak_app/helpers/DateWidget.dart';
import 'package:poopak_app/helpers/ScreenSize.dart';
import 'package:poopak_app/helpers/TimePicker.dart';
import 'package:poopak_app/helpers/const.dart';
import 'package:poopak_app/main.dart';
import 'package:poopak_app/pages/auth/CompleteForm.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:provider/provider.dart';

class selectDate extends StatefulWidget {
  @override
  _selectDateState createState() => _selectDateState();
}

List<Widget> getDates(BuildContext context) {
  var value = Provider.of<BuyValuableNotifier>(context, listen: true);
  List<Widget> datesTextFields = [];

  for (int i = 0; i < value.dateTime.length; i++) {
    datesTextFields.add(Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: DateWidget(i),
    ));
  }
  return datesTextFields;
}

class _selectDateState extends State<selectDate> {
  @override
  Widget build(BuildContext context) {
    var valuable = Provider.of<BuyValuableNotifier>(context, listen: false);
    return Container(
      height: ResponsiveApp().mq.size.height * 0.5,
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          bottomNavigationBar: Container(
           padding: const EdgeInsets.symmetric(horizontal: 12),
            child: nextPrevButton(
                color: Theme.of(context).accentColor,
                text: "تائید تاریخ",
                textColor: Colors.white,
                onPress: () {
                  if ((valuable.dateTime.isNotEmpty &&
                      valuable.dateTime
                          .any((element) => element != "")) )
                    Navigator.pop(context);
                  else
                    Fluttertoast.showToast(
                        msg: "تاریخ باید انتخاب شود",
                        textColor: Colors.white,
                        backgroundColor: Colors.red);
                }),
          ),
          backgroundColor: Theme.of(context).backgroundColor,
          resizeToAvoidBottomInset: false,
          body: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.date_range,
                        color: Colors.black54,
                      ),
                      SizedBox(
                        height: 40,
                        width: 8,
                      ),
                      Text(
                        "تاریخ",
                        style: TextStyle(color: Colors.black54),
                      ),
                    ],
                  ),
                  ...getDates(context),
                  Column(
                    children: [
                      Text("افزودن تاریخ جدید"),
                      SizedBox(
                        height: 8,
                      ),
                      Card(
                        color: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                        child: DottedBorder(
                          color: Colors.grey,
                          radius: Radius.circular(10),
                          borderType: BorderType.RRect,
                          strokeWidth: 2,
                          child: InkWell(
                            onTap: () {
                              bool flag = true;
                              for (int i = 0;
                                  i < valuable.dateTime.length;
                                  i++) {
                                if (valuable.dateTime[i] == "") {
                                  flag = false;
                                  break;
                                }
                              }
                              if (flag) valuable.addDateTime("");
                            },
                            child: Container(
                              margin: EdgeInsets.symmetric(
                                  horizontal: 24, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.transparent,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(10),
                                ),
                              ),
                              child: FittedBox(
                                child: Row(
                                  children: [
                                    Container(
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 2),
                                      child: DottedBorder(
                                        color: Colors.grey,
                                        borderType: BorderType.RRect,
                                        radius: Radius.circular(10),
                                        child: Text(
                                          "      +      ",
                                          style: TextStyle(color: Colors.grey),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 8),
                                      child: DottedBorder(
                                        color: Colors.grey,
                                        radius: Radius.circular(10),
                                        borderType: BorderType.RRect,
                                        child: Text(
                                          "      +      ",
                                          style: TextStyle(color: Colors.grey),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 8),
                                      child: DottedBorder(
                                        color: Colors.grey,
                                        radius: Radius.circular(10),
                                        borderType: BorderType.RRect,
                                        child: Text(
                                          "               +                ",
                                          style: TextStyle(color: Colors.grey),
                                        ),
                                      ),
                                    ),
                                    IgnorePointer(
                                      child: IconButton(
                                        onPressed: () {},
                                        icon: Icon(
                                          Icons.add_circle,
                                          color: Colors.green,
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
/*Row(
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
                      Container(
                          height: 200,
                          child: TimePickerWidget(

                            initial: valuable.time,
                            onChange: (s) {
                              valuable.time = s;
                            },
                          ))*/
