import 'dart:ui';

import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_inner_drawer/inner_drawer.dart';
import 'package:poopak_app/pages/AuthPopUp.dart';
import 'package:provider/provider.dart';

class CustomAppbar extends SliverPersistentHeaderDelegate {
  CustomAppbar({this.minExtent, @required this.maxExtent, this.innerDrawerKey});

  final double minExtent;
  final double maxExtent;
  final GlobalKey<InnerDrawerState> innerDrawerKey;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Stack(
      fit: StackFit.expand,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 22),
                child: IconButton(
                    icon: Icon(
                      EvaIcons.phoneOutline,
                      color: Colors.white,
                      size: 36,
                    ),
                    onPressed: () async {
                      await showGeneralDialog(
                        context: context,
                        barrierDismissible: true,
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
                            AuthBuild(),
                      );
                    }),
              ),
            ),
//            Icon(EvaIcons.personDoneOutline),
          ],
        ),
        Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 22,horizontal: 16),
              child: IconButton(
                icon: const Icon(

                  Icons.menu,
                  color: Colors.white,
                  size: 36,
                ),
                onPressed: () {
                  innerDrawerKey.currentState
                      .toggle(direction: InnerDrawerDirection.end);
                },
                tooltip: MaterialLocalizations.of(context).openAppDrawerTooltip,
              ),
            )),
      ],
    );
  }

  @override
  bool shouldRebuild(SliverPersistentHeaderDelegate oldDelegate) {
    return true;
  }

  @override
  FloatingHeaderSnapConfiguration get snapConfiguration => null;
}
