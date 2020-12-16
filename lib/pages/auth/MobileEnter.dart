import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';
import 'package:persian_number_utility/persian_number_utility.dart';
import 'package:poopak_app/helpers/EnsureVisible.dart';
import 'file:///I:/pflutter/poopak_app/lib/providers/ShowSpinnerProvider.dart';
import 'package:poopak_app/models/Design/AuthPopUpDesign.dart';
import 'package:poopak_app/services/AuthProvider.dart';
import 'package:poopak_app/services/FakeAuth.dart';
import 'package:provider/provider.dart';
import 'package:poopak_app/providers/signInOrSignUpProvider.dart';


class MobileEnter extends StatefulWidget {
  MobileEnter(this.pageController, this.editingController, this.scaffoldKey);

  final GlobalKey<ScaffoldState> scaffoldKey;

  final TextEditingController editingController;
  final PageController pageController;

  @override
  _MobileEnterState createState() => _MobileEnterState();
}

class _MobileEnterState extends State<MobileEnter> {
  FakeAuth fakeAuth = FakeAuth();
  Map<String, String> cacheUser = {'mobile': ''};
  final _mobileFocusNode = FocusNode();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  Future<String> _submitForm() async {
    if (!_formKey.currentState.validate()) {
      return null;
    }
    _formKey.currentState.save();
    Map<String, dynamic> successCache;
    var userService=Provider.of<UserServices>(context,listen: false);
    successCache = await userService.sendPin(cacheUser['mobile']);
//successCache=await fakeAuth.fakeMobile(cacheUser['mobile']);
    if (successCache['success'] == true) {
      FocusScope.of(context).unfocus();
      var loginType=Provider.of<SigninSignUpNotifier>(context,listen: false);
      loginType.setCachePin( successCache['pin']);
      print(successCache['pin']);

      loginType.changeLoginType(successCache['isLogin']?LoginType.SignIn:LoginType.SignUp);
      loginType.cacheNumber=successCache['mobile'];
      widget.pageController.nextPage(
          duration: Duration(milliseconds: 400), curve: Curves.linearToEaseOut);
    } else {
      return successCache['massage'];
    }

//    successCache = await x.signup(widget.editingController);
//
//    if (successCache['success'] == true) {
//      widget.pageController.previousPage(duration: null, curve: null);
//    } else {
//      SnackBar m = SnackBar(
//        content: Text(successCache['message'].toString()),
//        backgroundColor: Colors.white,
//      );
//      widget.scaffoldKey.currentState.showSnackBar(m);
//      return;
//    }
  }

  Widget _buildMobileTextField() {
    return EnsureVisibleWhenFocused(
      focusNode: _mobileFocusNode,
      child: TextFormField(

        style: TextStyle(fontSize: 12),
        textAlignVertical: TextAlignVertical.center,
        textDirection: TextDirection.ltr,
        inputFormatters: [
          MaskTextInputFormatter(
              mask: '#### ### ####', filter: {"#": RegExp(r'[0-9]|[۰-۹]')})
        ],
        controller: widget.editingController,
        textAlign: TextAlign.right,
        decoration: InputDecoration(

            helperText: ' ',
            hintText: '۰۰۰۰ ۳۴۵ ۰۹۱۲',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            prefixIcon: Icon(Icons.phone_android),
            labelText: 'شماره موبایل'),
        validator: (value) {
          String buffer;
          if (value.isEmpty) return 'لطفا یک شماره موبایل وارد نمایید';
          if (widget.editingController.text[0] != '0') {
            buffer = '0' + widget.editingController.text;
          } else {
            buffer = widget.editingController.text;
          }
          print(buffer
              .extractNumber()
              .toEnglishDigit()
              .isValidIranianMobileNumber());

          if(!buffer
              .extractNumber()
              .toEnglishDigit()
              .isValidIranianMobileNumber())
            return 'لطفا یک شماره موبایل صحیح وارد کنید';

        },
        onSaved: (newValue) {
          cacheUser['mobile'] = newValue.toEnglishDigit();
        },
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double width=MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: () => FocusScope.of(context).requestFocus(FocusNode()),
      child: Container(
        color: Colors.white,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Column(
              children: [
                Stack(
                  children: [
                    Container(
                      padding: EdgeInsets.only(top: 30),
                      alignment: Alignment.topCenter,
                      child: Image.asset(
                        'assets/images/AuthPageVector.png',
                        width: width*0.3,
                      ),
                    ),
                    Container(
                      alignment: Alignment.topCenter,
                      padding: EdgeInsets.only(top: 20),
                      child: Image.asset(
                        'assets/images/AuthPageHand.png',
                        width: width*0.28,
                      ),
                    ),
                    Positioned(
                        right: 5,
                        top: 5,
                        child: IconButton(
                            icon: Icon(EvaIcons.closeOutline),
                            onPressed: () {
                              Navigator.of(context).pop();
                            }))
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: Text(
                    'لطفا برای ورود یا ثبت نام شماره تلفن خود را وارد نمایید',
                    style: TextStyle(fontSize: 15),
                    textAlign: TextAlign.center,
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
                  child: Directionality(
                    textDirection: TextDirection.rtl,
                    child: Stack(

                      children: [
                        Container( child: _buildMobileTextField()),
                        Positioned(
                          left: 8,
                          top: 8,
                          child: Container(
                            height: 45,
                            width: MediaQuery.of(context).size.width*0.22,
                            child: Consumer<SpinnerShow>(
                              builder: (context, notifier, child) =>
                                  RaisedButton(
                                onPressed: () async {
                                  notifier.spinChange();
                                  notifier.errorMassageShow(null);
                                  String massage = await _submitForm();
                                  notifier.spinChange();
                                  notifier.errorMassageShow(massage);
                                },
                                child: !notifier.showSpinner
                                    ? Text(
                                        'دریافت کد',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                        ),
                                      )
                                    : CircularProgressIndicator(
                                        backgroundColor: Colors.white,
                                      ),
                                color: Theme.of(context).accentColor,
                                shape: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    borderSide: BorderSide(width: 0)),
                              ),
                              
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 1,
                          child: Consumer<SpinnerShow>(
                              builder: (context, value, child) =>
                                  AnimatedSwitcher(
                                      duration: Duration(milliseconds: 500),
                                      child: value.errorMassage != null
                                          ? Padding(
                                              padding: const EdgeInsets.only(
                                                  right: 8.0),
                                              child: Text(
                                                value.errorMassage,
                                                style: TextStyle(
                                                    color: Colors.red,
                                                    fontSize: 12),
                                              ),
                                            )
                                          : Container())

                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
