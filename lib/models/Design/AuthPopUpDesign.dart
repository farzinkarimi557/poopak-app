import 'package:flutter/material.dart';
import 'package:poopak_app/helpers/AuthOfssetProvider.dart';
import 'package:poopak_app/helpers/ShowSpinnerProvider.dart';
import 'file:///I:/pflutter/poopak_app/lib/pages/auth/AuthPopUp.dart';
import 'package:poopak_app/pages/auth/MobileEnter.dart';
import 'package:poopak_app/pages/auth/SignInOrSignUp.dart';
import 'package:provider/provider.dart';
enum LoginType{
SignIn,SignUp
}

class SigninSignUpNotifier extends ChangeNotifier{
  LoginType _loginType=LoginType.SignIn;
  LoginType get logintype=>_loginType;
  void changeLoginType(LoginType loginType){
    _loginType=loginType;
   notifyListeners();

  }

}

class AuthPopUpDesign extends StatelessWidget {
  AuthPopUpDesign(this.pageController,this.editingController,this.scaffoldKey);
  final PageController pageController;
  final TextEditingController editingController;
  final GlobalKey<ScaffoldState> scaffoldKey;
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        PageView(
          controller: pageController,
          children: [
            Page1(),
            Page2(),
          ],
        ),
        Consumer<PageOffsetNotifier>(
          builder: (context, notifier, child) {
            return Transform.translate(
              offset: notifier.offset != null
                  ? Offset((-notifier.offset + 330) * 0.3, 0)
                  : Offset(0, 0),
              child: Transform.scale(
                  scale: notifier.offset == null
                      ? 1
                      : (notifier.offset + 150) / 330 < 1
                      ? (notifier.offset + 150) / 330
                      : 1,
                  child: ChangeNotifierProvider(
                      create: (context) => SpinnerShow(),
                      child: MobileEnter(pageController,editingController,scaffoldKey))),
            );
          },
        ),
        Consumer<PageOffsetNotifier>(
            builder: (context, notifier, child) => Transform.translate(
                offset: notifier.offset != null
                    ? notifier.offset < 329
                    ? Offset(-notifier.offset + 1, 0)
                    : Offset(-332, 0)
                    : Offset(-332, 0),
                child: SignInOrSignUp(pageController)))
      ],
    );
  }
}
