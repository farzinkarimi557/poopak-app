import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:pinput/pin_put/pin_put.dart';
import 'package:poopak_app/helpers/const.dart';
import 'package:poopak_app/models/CustomShowDialog.dart';
import 'package:poopak_app/models/Design/AuthPopUpDesign.dart';
import 'package:poopak_app/models/Scaffolds.dart';
import 'package:provider/provider.dart';

class SignInOrSignUp extends StatelessWidget {
  SignInOrSignUp(this.pageController);

  final PageController pageController;

  @override
  Widget build(BuildContext context) {
    var loginType = Provider.of<SigninSignUpNotifier>(context, listen: false);
    return Container(
      decoration: BoxDecoration(
        boxShadow: [BoxShadow(blurRadius: 3, spreadRadius: 1)],
        color: Colors.white,
      ),
      child: Column(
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
                  loginType.logintype == LoginType.SignIn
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
                      pageController.nextPage(
                          duration: Duration(milliseconds: 500),
                          curve: Curves.linearToEaseOut);
                    }),
              )
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            child: Text(
              'یک پیامک حاوی یک کد یک کد چهار رقمی به شماره موبایل شما ارسال شد',
              style: TextStyle(fontSize: 16),
              textAlign: TextAlign.right,
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 16),
            child: PinPut(
validator: (value) {
  print(value);
  return value.toString();
},              
              submittedFieldDecoration: pinPutDecoration,
              selectedFieldDecoration: pinPutDecoration.copyWith(
                  color: Colors.deepPurple[200],
                  border: Border.all(color: Theme.of(context).accentColor)),
              followingFieldDecoration:
                  pinPutDecoration.copyWith(color: Colors.grey[200]),
              fieldsCount: 4,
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
            width: MediaQuery.of(context).size.width * 0.6,
            height: 48,
            child: RaisedButton(
              onPressed: () {
                if (loginType.logintype == LoginType.SignIn)
                  Navigator.of(context).pop();
                else {
                  Navigator.of(context).pop();
                  customAlartDialog(context, ScaffoldKeys.homePageScaffoldKey);
                }
              },
              child: Consumer<SigninSignUpNotifier>(
                builder: (context, notifier, child) => Text(
                  loginType.logintype == LoginType.SignIn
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
        ],
      ),
    );
  }
}
