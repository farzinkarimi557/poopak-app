import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:persian_datetime_picker/persian_datetime_picker.dart';
import 'package:persian_number_utility/persian_number_utility.dart';
import 'package:poopak_app/helpers/const.dart';
import 'package:poopak_app/main.dart';
import 'package:poopak_app/services/AuthProvider.dart';
import 'package:provider/provider.dart';

class ValuableNotifier extends ChangeNotifier {
  String _date = 'تاریخ تولد';
  Gender _selectedGender = Gender.man;

  String get date => _date;

  Gender get selectedGender => _selectedGender;

  void changeDate(String newDate) {
    _date = newDate;
    notifyListeners();
  }

  void changeGender(Gender newGender) {
    _selectedGender = newGender;
    notifyListeners();
  }
}

class CompleteForm extends StatefulWidget {
  CompleteForm(@required this.mobileNumber);

  final String mobileNumber;

  @override
  _CompleteFormState createState() => _CompleteFormState();
}

class _CompleteFormState extends State<CompleteForm> {
  FocusNode focusNodeEmail = FocusNode();
  FocusNode focusNodeName = FocusNode();
  TextEditingController emailController = TextEditingController();
  TextEditingController nameController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  void _submitForm() async {
    if (!_formKey.currentState.validate()) {
      // || !_formData['acceptTerms']) {
      return;
    }
    _formKey.currentState.save();
    Map<String, dynamic> cache;
    var valuable = Provider.of<ValuableNotifier>(context, listen: false);
    var userService = Provider.of<UserServices>(context, listen: false);

//    cache = await userService.sendRequastSignUp(emailController.text, nameController.text,valuable._date=='تاریخ تولد'?'':valuable._date,this.mobileNumber);
    if (cache['success'] == true) {
      Navigator.of(context).pop();
    } else {
      SnackBar m = SnackBar(
        content: Text(cache['message'].toString()),
        backgroundColor: Colors.white,
      );
    }
  }

  @override
  void dispose() {
    focusNodeEmail.dispose();
    focusNodeName.dispose();
    emailController.dispose();
    nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var valuable = Provider.of<ValuableNotifier>(context, listen: false);
    return Container(
      width: double.maxFinite,
      height: double.maxFinite,
      color: Colors.white,
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Form(
          child: SingleChildScrollView(
            child: Container(
              height: ResponsiveApp().mq.size.width * 0.99,
              padding:
              const EdgeInsets.symmetric(horizontal: 8.0, vertical: 16),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 48,
                    child: ListTile(
                      leading: Icon(Icons.person),
                      title: TextFormField(
                        textInputAction: TextInputAction.next,
                        textAlignVertical: TextAlignVertical.top,
                        onFieldSubmitted: (term) {
                          _fieldFocusChange(
                              context, focusNodeName, focusNodeEmail);
                        },
                        decoration: InputDecoration(
                            border: OutlineInputBorder(),
                            labelText: 'نام و نام خانوادگی'),
                        focusNode: focusNodeName,
                        validator: (value) {
                          if (value.length < 5) return 'اسم وارد شده صحیح نیست';
                        },
                        controller: nameController,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  Container(
                    height: 48,
                    child: ListTile(
                      leading: Container(
                          child: Icon(
                            Icons.email,
                          )),
                      title: TextFormField(
                        textAlign: TextAlign.left,
                        textAlignVertical: TextAlignVertical.top,
                        focusNode: focusNodeEmail,
                        controller: emailController,
                        keyboardType: TextInputType.emailAddress,
                        validator: (String value) {
                          if (value.isEmpty ||
                              !RegExp(
                                  r"[a-z0-9!#$%&'*+/=?^_`{|}~-]+(?:\.[a-z0-9!#$%&'*+/=?^_`{|}~-]+)*@(?:[a-z0-9](?:[a-z0-9-]*[a-z0-9])?\.)+[a-z0-9](?:[a-z0-9-]*[a-z0-9])?")
                                  .hasMatch(value)) {
                            return 'ایمیل نامعتبر';
                          }
                        },
                        decoration: InputDecoration(
                            border: OutlineInputBorder(), labelText: 'ایمیل'),
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 12,
                  ),
                  Container(
                    height: 48,
                    child: ListTile(
                        leading: Icon(EvaIcons.calendar),
                        title: GestureDetector(
                          onTap: () async {
                            await showPersianDatePicker(context: context,
                                initialDate: valuable.date=='تاریخ تولد'? Jalali.now():valuable.date,
                                firstDate: Jalali.now().addDays(-5),


                                lastDate: Jalali.now().addDays(5)
,
                            );
                          },
                          child: Container(
                              height: double.maxFinite,
                              alignment: Alignment.centerRight,
                              decoration: BoxDecoration(
                                  border: Border.all(color: Colors.grey),
                                  borderRadius: BorderRadius.circular(5)),
                              child: Padding(
                                padding:
                                const EdgeInsets.symmetric(horizontal: 16),
                                child: Consumer<ValuableNotifier>(
                                    builder: (_, value, __) =>
                                        Text(
                                          valuable._date.toString(),
                                          style: TextStyle(
                                              color: value._date == 'تاریخ تولد'
                                                  ? Colors.grey[700]
                                                  : Colors.black),
                                        )),
                              )),
                        )),
                  ),
                  SizedBox(
                    height: 16,
                  ),
                  Container(
                    width: double.maxFinite,
                    child: Row(
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Consumer<ValuableNotifier>(
                              builder: (_, value, __) =>
                                  AnimatedContainer(
                                    decoration: BoxDecoration(
                                        border: value._selectedGender ==
                                            Gender.man
                                            ? selectedGenderBorder
                                            : unselectedGenderBorder,
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(10),
                                        boxShadow: []),
                                    duration: Duration(milliseconds: 200),
                                    child: TextButton(
                                      child: Text(
                                        'مرد',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color:
                                            value._selectedGender == Gender.man
                                                ? Theme
                                                .of(context)
                                                .accentColor
                                                : Colors.grey,
                                            fontSize: 16),
                                      ),
                                      onPressed: () {
                                        if (valuable._selectedGender ==
                                            Gender.man)
                                          return null;
                                        else {
                                          valuable.changeGender(Gender.man);
                                        }
                                      },
                                    ),
                                  ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Consumer<ValuableNotifier>(
                              builder: (_, value, __) =>
                                  AnimatedContainer(
                                    decoration: BoxDecoration(
                                        color: Colors.white,
                                        border:
                                        value._selectedGender == Gender.woman
                                            ? selectedGenderBorder
                                            : unselectedGenderBorder,
                                        borderRadius: BorderRadius.circular(10),
                                        boxShadow: []),
                                    duration: Duration(milliseconds: 200),
                                    child: TextButton(
                                      child: Text('زن',
                                          style: TextStyle(
                                              color: value._selectedGender ==
                                                  Gender.woman
                                                  ? Theme
                                                  .of(context)
                                                  .accentColor
                                                  : Colors.grey,
                                              fontSize: 16)),
                                      onPressed: () {
                                        if (valuable._selectedGender ==
                                            Gender.woman)
                                          return null;
                                        else {
                                          valuable.changeGender(Gender.woman);
                                        }
                                      },
                                    ),
                                  ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),

                  Row(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  border: Border.all(color: Colors.black),
                                  borderRadius: BorderRadius.circular(10)),
                              child: TextButton(
                                onPressed: () {},
                                child: Text(
                                  'انصراف',
                                  style: TextStyle(color: Colors.black),
                                ),
                              )),
                        ),
                      ),
                      Expanded(
                        flex: 2,
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Container(
                              decoration: BoxDecoration(
                                  color: Theme
                                      .of(context)
                                      .accentColor,
                                  borderRadius: BorderRadius.circular(10)),
                              child: TextButton(
                                onPressed: () {},
                                child: Text(
                                  'ثبت نام',
                                  style: TextStyle(color: Colors.white),
                                ),
                              )),
                        ),
                      ),
                    ],
                  ) // birthday
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

_fieldFocusChange(BuildContext context, FocusNode currentFocus,
    FocusNode nextFocus) {
  currentFocus.unfocus();
  FocusScope.of(context).requestFocus(nextFocus);
}

String format(Date d) {
  final f = d.formatter;

  return '${f.yyyy}/${f.mm}/${f.dd}';
}