import 'package:flutter/material.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:persian_datetime_picker/persian_datetime_picker.dart';
import 'package:poopak_app/helpers/ScreenSize.dart';
import 'package:poopak_app/helpers/const.dart';
import 'package:poopak_app/main.dart';
import 'package:poopak_app/pages/auth/CompleteForm.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:provider/provider.dart';
import 'package:persian_number_utility/src/extensions.dart';

class DateWidget extends StatefulWidget {
  final int index;

  DateWidget(this.index);

  @override
  _DateWidgetState createState() => _DateWidgetState();
}

class _DateWidgetState extends State<DateWidget> {
  final TextEditingController textEditingController = TextEditingController();

  @override
  void dispose() {
    textEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var valuable = Provider.of<BuyValuableNotifier>(context, listen: false);
    bool hasData = valuable.getSingleDateTime(widget.index) == null;
    bool selectedTomorrow = hasData
        ? false
        : valuable.getSingleDateTime(widget.index) ==
            format(Jalali.now().addDays(1));
    bool selectedToday = hasData
        ? false
        : valuable.getSingleDateTime(widget.index) == format(Jalali.now());
    bool selectedMonth = selectedToday
        ? false
        : selectedTomorrow
            ? false
            : valuable.getSingleDateTime(widget.index) == ""
                ? false
                : true;
    return Column(
      children: [
        Consumer<BuyValuableNotifier>(
          builder: (_, value, __) =>
              value.getSingleDateTime(widget.index) == ""
                  ? Text("انتخاب تاریخ")
                  : Text(value.dateTime[widget.index]),
        ),
        FittedBox(
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Consumer<BuyValuableNotifier>(
                  builder: (_, __, ___) {
                    return dateSelectButton(
                      color: Theme.of(context).accentColor,
                      text: "امروز",
                      isSelected: selectedToday,
                      onsSelect: () {
                        textEditingController.clear();

                        !selectedToday
                            ? valuable.chooseDateTime(
                                format(Jalali.now()), widget.index)
                            : valuable.deleteDateTime(format(Jalali.now()));
                      },
                    );
                  },
                ),
              ),
              Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Consumer<BuyValuableNotifier>(
                    builder: (_, __, ___) {
                      return dateSelectButton(
                          color: Theme.of(context).accentColor,
                          text: "فردا",
                          isSelected: selectedTomorrow,
                          onsSelect: () {
                            textEditingController.clear();
                            !selectedTomorrow
                                ? valuable.chooseDateTime(
                                    format(Jalali.now().addDays(1)),
                                    widget.index)
                                : valuable.deleteDateTime(
                                    format(Jalali.now().addDays(1)));
                          });
                    },
                  )),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Consumer<BuyValuableNotifier>(
                  builder: (_, __, ___) {
                    return FittedBox(
                      child: dateSelectButton(
                        color: Theme.of(context).accentColor,
                        text: "انتخاب تاریخ",
                        isSelected: selectedMonth,
                        icon: Icons.arrow_drop_down,
                        onsSelect: () {
                          showMaterialModalBottomSheet(
                            context: context,
                            builder: (context) => Container(
                              child: Stack(
                                children: [
//                                  PersianDatePicker(
//
//                                          selectedDayBackgroundColor:
//                                              Theme.of(context).accentColor,
//                                          onChange: (oldText, newText) =>
//                                              valuable.chooseDateTime(
//                                                  newText.toEnglishDigit(),
//                                                  widget.index),
//                                          farsiDigits: true,
//                                          currentDayBorderColor:
//                                              Theme.of(context).accentColor,
//                                          selectBotton: () {
//                                            Navigator.of(context).pop();
//                                          },
//                                          weekCaptionsBackgroundColor:
//                                              Theme.of(context).accentColor,
//                                          currentDayTextStyle: TextStyle(
//                                              fontSize: 21,
//                                              fontWeight: FontWeight.bold),
//                                          datePickerHeight:
//                                              ResponsiveApp().mq.size.height * 0.65,
//                                          dayBlockRadius: 200,
//                                      minDatetime: format(Jalali.now()),
//                                      maxDatetime: format(Jalali.now().addMonths(1)),
//                                          daysBorderColor:
//                                              Colors.grey.withOpacity(0.5),
//                                          daysTextStyle: TextStyle(
//                                              fontWeight: FontWeight.bold,
//                                              fontSize: 19),
//                                          fontFamily: 'NotoArabic',
//                                          monthSelectionAnimationCurve:
//                                              Curves.bounceIn,
//                                          selectedDayTextStyle: TextStyle(
//                                              fontWeight: FontWeight.bold,
//                                              color: Colors.white,
//                                              fontSize: 19),
//                                          rangeLastDaySelectedBackgroundColor:
//                                              Colors.green,
//                                          rangeFirstDaySelectedBackgroundColor:
//                                              Theme.of(context).accentColor,
//                                          headerTodayIcon: Icon(
//                                            Icons.date_range,
//                                            color: Colors.green,
//                                          ),
//                                          controller: textEditingController)
//                                      .init(),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
              ),
              IconButton(
                  onPressed: valuable.dateTime.length == 1
                      ? null
                      : widget.index == valuable.dateTime.length-1
                          ? () {valuable.deleteDateTimeRemove(widget.index);}
                          : null,
                  icon: valuable.dateTime.length == 1
                      ? Icon(
                          Icons.check_circle,
                          color: Theme.of(context).accentColor,
                        )
                      : widget.index == valuable.dateTime.length-1
                          ? Icon(
                              Icons.remove_circle,
                              color: Colors.red,
                            )
                          : Icon(
                              Icons.check_circle,
                              color: Theme.of(context).accentColor,
                            )),
            ],
          ),
        ),
      ],
    );
  }
}

