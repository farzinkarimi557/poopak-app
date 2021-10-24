import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:poopak_app/main.dart';
import 'package:poopak_app/pages/auth/MobileEnter.dart';
import 'package:poopak_app/pages/auth/SignInOrSignUp.dart';
import 'package:poopak_app/providers/AuthOfssetProvider.dart';
import 'package:poopak_app/providers/ShowSpinnerProvider.dart';
import 'package:poopak_app/providers/signInOrSignUpProvider.dart';

import 'package:poopak_app/models/Design/AuthPopUpDesign.dart';
import 'package:poopak_app/services/AuthProvider.dart';
import 'package:provider/provider.dart';

class AuthBuild extends StatefulWidget {
  AuthBuild();

  @override
  _AuthBuildState createState() => _AuthBuildState();
}

class _AuthBuildState extends State<AuthBuild> {
  TextEditingController editingController = TextEditingController();
  var keyOne = GlobalKey<NavigatorState>();

  @override
  void dispose() {
    editingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var userService = Provider.of<UserServices>(context, listen: false);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: userService),
      ],
      child: AlertDialog(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        content: Container(
          width: ResponsiveApp().mq.size.width * 0.8,
          height: ResponsiveApp().mq.size.width * 0.9,
          child: Scaffold(
            resizeToAvoidBottomInset: false,
            body: ChangeNotifierProvider(
              create: (context) => SigninSignUpNotifier(),
              child: MultiProvider(
                providers: [
                  ChangeNotifierProvider(
                    create: (context) => SpinnerShow(),
                  ),
                ],
                child: Container(
                  child: Navigator(
                    key: keyOne,
                    onGenerateRoute: (routeSettings) {
                      return MaterialPageRoute(
                        builder: (_) =>
                            MobileEnter(keyOne, editingController,context),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ),
        contentPadding: EdgeInsets.all(1),
        elevation: 5,
      ),
    );
  }
}

class Page1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}

class Page2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}

class complete extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
