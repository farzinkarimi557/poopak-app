import 'dart:async';

import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';
import 'package:poopak_app/helpers/pinField.dart';
import '../../view/main.dart';
import 'package:poopak_app/pages/auth/CompleteForm.dart';
import 'package:poopak_app/providers/signInOrSignUpProvider.dart';

import 'package:poopak_app/models/Design/AuthPopUpDesign.dart';
import 'package:poopak_app/services/AuthProvider.dart';

import 'package:provider/provider.dart';

class SignInOrSignUp extends StatefulWidget {
  SignInOrSignUp(this.keyOne, this.ctx);

  final GlobalKey<NavigatorState> keyOne;
  final BuildContext ctx;

  @override
  _SignInOrSignUpState createState() => _SignInOrSignUpState();
}

class _SignInOrSignUpState extends State<SignInOrSignUp> {
  final formKey = GlobalKey<FormState>();
  final TextEditingController textEditingController = TextEditingController();
  String currentText = "";

  Future<void> _submitForm() async {
    var errorCheck = Provider.of<SigninSignUpNotifier>(context, listen: false);
    var userService = Provider.of<UserServices>(context, listen: false);
    if (!formKey.currentState!.validate()) {
      return null;
    }
    formKey.currentState!.save();
    if (errorCheck.loginType == LoginType.SignIn) {
      var response = await userService.requestSignIn(errorCheck.cacheNumber);
      if (response == "success" &&
          errorCheck.cachePin.toString() == textEditingController.text) {
        Navigator.of(widget.ctx).pop();
      } else {
        errorCheck.changeError(true);
        return null;
      }
    } else {
      if (errorCheck.cachePin.toString() == textEditingController.text) {
        Navigator.of(context).push(PageTransition(
            child: ChangeNotifierProvider(
                create:(_) =>  ValuableNotifier(),
                builder:(__, _) =>  CompleteForm(errorCheck.cacheNumber!, widget.ctx)),
            type: PageTransitionType.leftToRight));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Container(
          width: ResponsiveApp().mq.size.width * 0.8,
          height: ResponsiveApp().mq.size.width * 0.9,
          decoration: BoxDecoration(
//        boxShadow: [BoxShadow(blurRadius: 3, spreadRadius: 1)],
            color: Colors.white,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                    builder: (_, notifier, __) => Text(
                      notifier.loginType == LoginType.SignIn
                          ? 'ورود کاربر'
                          : 'ثبت نام کاربر',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 5, top: 5),
                    child: IconButton(
                        icon: Icon(EvaIcons.arrowForward),
                        onPressed: () {
                          Navigator.of(context).pop();
                          }),
                  )
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
                child: Text(
                  'یک پیامک حاوی یک کد یک کد چهار رقمی به شماره موبایل شما ارسال شد',
                  style: TextStyle(fontSize: 12),
                  textAlign: TextAlign.right,
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 6),
                child: Consumer<SigninSignUpNotifier>(
                  builder: (_, __, ___) => Form(
                      key: formKey,
                      child:
                          pinField(context, textEditingController, currentText)),
                ),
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
                margin: EdgeInsets.symmetric(horizontal: 20,vertical: 16),
                height: 46,
                width: double.maxFinite,
                child: RaisedButton(
                  onPressed: () async {
                    await _submitForm();
                  },
                  child: Consumer<SigninSignUpNotifier>(
                    builder: (_, notifier, __) => Text(
                      notifier.loginType == LoginType.SignIn
                          ? 'ورود'
                          : 'تکمیل اطلاعات',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),
                  color: Theme.of(context).accentColor,
                  shape: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: BorderSide(width: 0)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
