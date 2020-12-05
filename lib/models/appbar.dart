import 'dart:ui';

import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_inner_drawer/inner_drawer.dart';
import 'package:poopak_app/helpers/searchTextField.dart';


class CustomAppbar extends SliverPersistentHeaderDelegate {
  CustomAppbar({this.minExtent, @required this.maxExtent, this.innerDrawerKey});

  final double minExtent;
  final double maxExtent;
  final GlobalKey<InnerDrawerState> innerDrawerKey;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
   double width= MediaQuery.of(context).size.width;
    return Stack(
      fit: StackFit.expand,
      children: [
        Align(
            alignment: Alignment.topCenter,
            child: Container(height :80,color:Colors.white)),
        Align(
          alignment: Alignment.topLeft,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 22),
            child: IconButton(
                icon: Icon(
                  EvaIcons.phoneOutline,
                  color: Theme.of(context).accentColor,
                  size: 36,
                ),
                onPressed: () async {}),
          ),
        ),
        Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 22, horizontal: 16),
              child: IconButton(
                icon:Icon(
                  EvaIcons.menu,
                  color: Theme.of(context).accentColor,
                  size: 34,
                ),
                onPressed: () {
                  innerDrawerKey.currentState
                      .toggle(direction: InnerDrawerDirection.start);
                },
                tooltip: MaterialLocalizations.of(context).openAppDrawerTooltip,
              ),
            )),
        Positioned(
          height: 50-shrinkOffset,
          width: width * 0.93,
          top: 80,
          left: width * 0.035,
          child: Opacity(
            opacity: 1-shrinkOffset/60>0?1 - shrinkOffset / 60:0,
            child: searchBarTextField(context,shrinkOffset)
          ),
        )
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
