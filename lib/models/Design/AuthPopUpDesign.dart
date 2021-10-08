import 'package:flutter/material.dart';
import 'package:poopak_app/main.dart';
import 'package:poopak_app/providers/AuthOfssetProvider.dart';
import 'package:poopak_app/providers/ShowSpinnerProvider.dart';

import 'package:poopak_app/pages/auth/CompleteForm.dart';
import 'package:poopak_app/pages/auth/AuthPopUp.dart';
import 'package:poopak_app/pages/auth/MobileEnter.dart';
import 'package:poopak_app/pages/auth/SignInOrSignUp.dart';
import 'package:poopak_app/providers/signInOrSignUpProvider.dart';
import 'package:provider/provider.dart';

enum LoginType { SignIn, SignUp }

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
    return Stack(
      children: [
        Consumer<PageOffsetNotifier>(
          builder: (_, notifier, child) {
            return Transform.translate(
                offset: notifier.offset != null
                    ? Offset((notifier.offset)! * 0.3, 0)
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
              ],
              child:
                  MobileEnter(pageController, editingController, scaffoldKey)),
        ),
        Consumer<PageOffsetNotifier>(
          builder: (_, notifier, child) {
            return Transform.translate(
                offset: notifier.offset != null
                    ? notifier.offset! < ResponsiveApp().mq.size.width * 0.8
                        ? Offset(
                            notifier.offset! -
                                ResponsiveApp().mq.size.width * 0.78,
                            0)
                        : Offset(
                            (notifier.offset! -
                                    ResponsiveApp().mq.size.width * 0.8) *
                                0.7,
                            0)
                    : Offset(-ResponsiveApp().mq.size.width, 0),
                child: child);
          },
          child: SignInOrSignUp(pageController),
        ),
        Consumer<SigninSignUpNotifier>(
          builder: (_, __, child) =>
              signUpCreate.loginType == LoginType.SignUp ? child! : Container(),
          child: Consumer<PageOffsetNotifier>(
            builder: (_, value, child) {
              print(value.offset);
              return Transform.translate(
                offset: value.offset != null
                    ? value.offset! < (ResponsiveApp().mq.size.width * 0.78) * 2
                        ? Offset(
                            value.offset! -
                                (ResponsiveApp().mq.size.width * 0.8) * 2,
                            0)
                        : Offset(0, 0)
                    : Offset((ResponsiveApp().mq.size.width * 0.8) * 2, 0),
                child: child,
              );
            },
            child: ChangeNotifierProvider(
                create: (context) => ValuableNotifier(),
                child: CompleteForm(editingController.text)),
          ),
        ),
        IgnorePointer(
          child: PageView(
            controller: pageController,
            children: [
              complete(),
              Page1(),
              Page2(),
            ],
          ),
        ),
      ],
    );
  }
}
