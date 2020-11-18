import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:poopak_app/pages/auth/AuthPopUp.dart';


Future<void> customAlartDialog(BuildContext context,final GlobalKey<ScaffoldState> scaffoldKey)async{
  return await showGeneralDialog(
    context: context,
    barrierDismissible: false,
    barrierLabel: '',
    barrierColor: Colors.black38,
    transitionDuration: Duration(milliseconds: 200),
    transitionBuilder: (ctx, anim1, anim2, child) =>
        BackdropFilter(
          filter: ImageFilter.blur(
              sigmaX: 6 * anim1.value, sigmaY: 8 * anim1.value),
          child: FadeTransition(
            child: child,
            opacity: anim1,
          ),
        ),
    pageBuilder: (context, animation, secondaryAnimation) =>
        AuthBuild(scaffoldKey),
  );



}

