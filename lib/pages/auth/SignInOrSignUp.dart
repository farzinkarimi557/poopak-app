import 'dart:async';

import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:poopak_app/helpers/ShowSpinnerProvider.dart';

import 'package:poopak_app/helpers/const.dart';
import 'package:poopak_app/models/CustomShowDialog.dart';
import 'package:poopak_app/models/Design/AuthPopUpDesign.dart';
import 'package:poopak_app/models/Scaffolds.dart';
import 'package:poopak_app/services/AuthProvider.dart';
import 'package:provider/provider.dart';

class SignInOrSignUp extends StatefulWidget {
  SignInOrSignUp(this.pageController);

  final PageController pageController;

  @override
  _SignInOrSignUpState createState() => _SignInOrSignUpState();
}

class _SignInOrSignUpState extends State<SignInOrSignUp> {
  final TextEditingController textEditingController = TextEditingController();
  final formKey = GlobalKey<FormState>();

  String currentText = "";

  Future<void> _submitForm() async {
    var errorCheck = Provider.of<SigninSignUpNotifier>(context, listen: false);
    var userService = Provider.of<UserServices>(context, listen: false);

    if (formKey.currentState.validate()) {
      errorCheck.hasError = true;
      return null;
    }
    formKey.currentState.save();
    if (errorCheck.loginType == LoginType.SignIn) {
      var response = await userService.requastSignIn(errorCheck.cacheNumber);
      errorCheck.hasError = false;
      if (response) {
        Navigator.of(context).pop();
      } else {
        errorCheck.hasError = true;
        return null;
      }
    } else {
      errorCheck.hasError = false;
      widget.pageController.nextPage(
          duration: Duration(milliseconds: 500), curve: Curves.linearToEaseOut);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
//        boxShadow: [BoxShadow(blurRadius: 3, spreadRadius: 1)],
        color: Colors.white,
      ),
      child: ListView(
        padding: EdgeInsets.only(top: 3),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                  icon: Icon(
                    Icons.check,
                    color: Colors.white,
                  ),
                  onPressed: null),
              Consumer<SigninSignUpNotifier>(
                builder: (context, notifier, child) => Text(
                  notifier.loginType == LoginType.SignIn
                      ? 'ورود کاربر'
                      : 'ثبت نام کاربر',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(right: 5, top: 5),
                child: IconButton(
                    icon: Icon(EvaIcons.arrowForward),
                    onPressed: () {
                      //todo
                      widget.pageController.nextPage(
                          duration: Duration(milliseconds: 500),
                          curve: Curves.linearToEaseOut);
                    }),
              )
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
            child: Text(
              'یک پیامک حاوی یک کد یک کد چهار رقمی به شماره موبایل شما ارسال شد',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.right,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 6),
            child: Consumer<SigninSignUpNotifier>(
              builder: (context, value, child) => Form(
                key: formKey,
                child: PinCodeTextField(
                  autoDismissKeyboard: true,
                  appContext: context,
//              pastedTextStyle: TextStyle(
//                color: Colors.green.shade600,
//                fontWeight: FontWeight.bold,
//              ),
                  errorTextSpace: 30,

                  length: 4,
                  obscureText: false,
                  animationType: AnimationType.fade,
                  validator: (v) {
                    if (value.hasError == true)
                      return 'رمز غلط است';
                    else
                      return null;
                  },
                  pinTheme: PinTheme(
                      selectedFillColor: Colors.transparent,
                      inactiveFillColor: Colors.transparent,
                      shape: PinCodeFieldShape.box,
                      borderRadius: BorderRadius.circular(15),
                      selectedColor: Colors.deepPurple[700],
                      fieldHeight: 50,
                      fieldWidth: 42,
                      activeFillColor: Colors.white,
                      inactiveColor: Colors.blueGrey,
                      activeColor:
                          value.hasError ? Colors.red : Colors.teal[700]),

                  cursorColor: Colors.black,
                  animationDuration: Duration(milliseconds: 300),
                  textStyle: TextStyle(fontSize: 16, height: 1.6),
                  enableActiveFill: true,
                  controller: textEditingController,
                  inputFormatters: [
                    MaskTextInputFormatter(
                        mask: '####', filter: {"#": RegExp(r'[0-9]|[۰-۹]')})
                  ],
                  keyboardType: TextInputType.number,

                  onCompleted: (v) {
                    if (value.cachePin.toString() == v) print("Completed");
                  },
                  // onTap: () {
                  //   print("Pressed");
                  // },
                  onChanged: (value) {
                    print(value);
                    currentText = value;
                  },

                  beforeTextPaste: (text) {
                    print("Allowing to paste $text");
                    //if you return true then it will show the paste confirmation dialog. Otherwise if false, then nothing will happen.
                    //but you can show anything you want here, like your pop up saying wrong paste format or etc
                    return true;
                  },
                ),
              ),
            ),
          ),
          SizedBox(
            height: 15,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                  onTap: () {},
                  child: Text(
                    'تلاش دوباره',
                    style: TextStyle(
                        decoration: TextDecoration.underline,
                        color: Theme.of(context).accentColor),
                  )),
              Text('پیامکی دریافت نکردید؟'),
            ],
          ),
          SizedBox(
            height: 10,
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 20),
            height: 46,
            child: Consumer<SpinnerShow>(
              builder: (context, notifier, child) => RaisedButton(
                onPressed: () async {
                  notifier.spinChange();
                  notifier.errorMassageShow(null);
                  await _submitForm();
                  notifier.spinChange();
                },
                child: notifier.showSpinner
                    ? CircularProgressIndicator(
                        backgroundColor: Colors.white,
                      )
                    : Consumer<SigninSignUpNotifier>(
                        builder: (context, notifier, child) => Text(
                          notifier.loginType == LoginType.SignIn
                              ? 'ورود'
                              : 'تکمیل اطلاعات',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                          ),
                        ),
                      ),
                color: Theme.of(context).accentColor,
                shape: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: BorderSide(width: 0)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
