import 'dart:math';

import 'package:flutter/material.dart';
import 'package:poopak_app/helpers/AuthOfssetProvider.dart';
import 'package:poopak_app/helpers/ShowSpinnerProvider.dart';
import 'package:poopak_app/pages/auth/CompleteForm.dart';
import 'file:///I:/pflutter/poopak_app/lib/pages/auth/AuthPopUp.dart';
import 'package:poopak_app/pages/auth/MobileEnter.dart';
import 'package:poopak_app/pages/auth/SignInOrSignUp.dart';
import 'package:poopak_app/services/AuthProvider.dart';
import 'package:provider/provider.dart';

enum LoginType { SignIn, SignUp }

class SigninSignUpNotifier extends ChangeNotifier {
  LoginType _loginType = LoginType.SignUp;
  int _cachePin = 1234;
  bool hasError = false;

  LoginType get logintype => _loginType;

  int get cachePin => _cachePin;

  void changeLoginType(LoginType loginType) {
    _loginType = loginType;
    notifyListeners();
  }
}

class AuthPopUpDesign extends StatelessWidget {
  AuthPopUpDesign(
      this.pageController, this.editingController, this.scaffoldKey);

  final PageController pageController;
  final TextEditingController editingController;
  final GlobalKey<ScaffoldState> scaffoldKey;

  @override
  Widget build(BuildContext context) {
    var signUpCreate =
        Provider.of<SigninSignUpNotifier>(context, listen: false);
    double width = MediaQuery.of(context).size.width;
    return Stack(
      children: [
        IgnorePointer(
          child: Consumer<PageOffsetNotifier>(
            builder: (context, notifier, child) {
              print(notifier.offset);
              return Transform.translate(
                  offset: notifier.offset != null
                      ? Offset((notifier.offset) * 0.3, 0)
                      : Offset(0, 0),
                  child:
//                Transform.scale(
//                    scale: notifier.offset == null
//                        ? 1
//                        : (notifier.offset )  > 20
//                            ?  (1.8-log(notifier.offset)/4)
//
//                            : 1,
                      child);
            },
            child: MultiProvider(
                providers: [
                  ChangeNotifierProvider(
                    create: (context) => SpinnerShow(),
                  ),
                  ChangeNotifierProvider(
                    create: (context) => UserServices(),
                  ),
                ],
                child: MobileEnter(
                    pageController, editingController, scaffoldKey)),
          ),
        ),
        IgnorePointer(
          child: Consumer<PageOffsetNotifier>(
            builder: (context, notifier, child) {
              return Transform.translate(
                  offset: notifier.offset != null
                      ? notifier.offset < width*0.8
                          ? Offset(notifier.offset - width*0.8, 0)
                          : Offset((notifier.offset- width*0.8)*0.7, 0)
                      : Offset(-width, 0),
                  child: child);
            },
            child: SignInOrSignUp(pageController),
          ),
        ),
        IgnorePointer(
          child: Consumer<SigninSignUpNotifier>(
            builder: (context, notifier, child) =>
                signUpCreate.logintype == LoginType.SignUp
                    ? child
                    : Container(),
            child: Consumer<PageOffsetNotifier>(
              builder: (context, value, child) {
                return Transform.translate(
                    offset:value.offset!=null?
                         value.offset <width*1.62
                            ? Offset(value.offset-width*1.6, 0)
                            : Offset(-width*0.8,0):Offset(width*1.6, 0),child: child,);
              },
              child: CompleteForm(),
            ),
          ),
        ),
        Directionality(
          textDirection: TextDirection.rtl,
          child: PageView(
            controller: pageController,
            children: [
              x(),
              Page1(),
              Page2(),
            ],
          ),
        ),
      ],
    );
  }
}
