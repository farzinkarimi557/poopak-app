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
  AuthPopUpDesign(this.materialKey, this.editingController, this.scaffoldKey);

  final GlobalKey<NavigatorState> materialKey;
  final TextEditingController editingController;
  final GlobalKey<ScaffoldState> scaffoldKey;

  @override
  Widget build(BuildContext context) {
    var signUpCreate =
        Provider.of<SigninSignUpNotifier>(context, listen: false);
    return Stack(
      children: [

      ],
    );
  }
}
