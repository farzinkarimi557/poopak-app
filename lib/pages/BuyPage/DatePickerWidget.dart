import 'package:flutter/material.dart';
import 'package:persian_datetime_picker/persian_datetime_picker.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:provider/provider.dart';
import 'package:shamsi_date/shamsi_date.dart';

class DatePickerWidget extends StatefulWidget {
  @override
  _DatePickerWidgetState createState() => _DatePickerWidgetState();
}

class _DatePickerWidgetState extends State<DatePickerWidget> {
  @override
  Widget build(BuildContext context) {
    var valuable=Provider.of<BuyValuableNotifier>(context,listen: false);
    Jalali now=Jalali.now();
    print(Jalali.now().addMonths(1));

    return Scaffold(

      body: Container(
        width: MediaQuery.of(context).size.width,
          child:
          SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: PersianDateTimePicker(

              color: Colors.white12,
              initial: format(now),
              min: format(now.addDays(-1)),
              max: format(now.addMonths(1)),
              type: 'date',
              onSelect: (date) {
                valuable.dateTime=date;
              },
            ),
          )),
    );
  }
}
String format(Date d) {
  final f = d.formatter;

  return '${f.yyyy}/${f.mm}/${f.dd}';
}