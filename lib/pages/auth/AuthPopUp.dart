import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:poopak_app/main.dart';
import 'file:///I:/pflutter/poopak_app/lib/providers/AuthOfssetProvider.dart';
import 'package:poopak_app/providers/signInOrSignUpProvider.dart';

import 'package:poopak_app/models/Design/AuthPopUpDesign.dart';
import 'package:poopak_app/services/AuthProvider.dart';
import 'package:provider/provider.dart';

class AuthBuild extends StatefulWidget {
  AuthBuild(this.scaffoldKey);

  final GlobalKey<ScaffoldState> scaffoldKey;

  @override
  _AuthBuildState createState() => _AuthBuildState();
}

class _AuthBuildState extends State<AuthBuild> {
  PageController pageController = PageController(initialPage: 0);
  TextEditingController editingController = TextEditingController();

  @override
  void dispose() {
    pageController.dispose();
    editingController.dispose();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    var userService=Provider.of<UserServices>(context,listen: false);

    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (context) => PageOffsetNotifier(pageController),
        ),
        ChangeNotifierProvider.value(value: userService),
      ],
      child: AlertDialog(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        content: Container(
            width: ResponsiveApp().mq.size.width * 0.8,
            height: ResponsiveApp().mq.size.width * 0.9,
            child: ChangeNotifierProvider(
                create: (context) => SigninSignUpNotifier(),
                child: AuthPopUpDesign(
                    pageController, editingController, widget.scaffoldKey))),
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
