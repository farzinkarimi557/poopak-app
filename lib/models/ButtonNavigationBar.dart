import 'package:custom_navigation_bar/custom_navigation_bar.dart';
import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:poopak_app/models/ScrollControllers.dart';
import 'package:poopak_app/providers/CurrentTabProvider.dart';
import 'package:provider/provider.dart';

class MyNavigationBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var currentTab = Provider.of<CurrentTab>(context, listen: false);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Consumer<CurrentTab>(
        builder: (_, __, ___) => CustomNavigationBar(
          borderRadius: const Radius.circular(15),
          isFloating: true,
          currentIndex: currentTab.currentTab,
          scaleFactor: 0.5,
          iconSize: 28,
          strokeColor: Theme.of(context).accentColor,
          selectedColor: Theme.of(context).accentColor,
          items: [
            CustomNavigationBarItem(
                icon: Icon(EvaIcons.home), showBadge: false),
            CustomNavigationBarItem(
                icon: Icon(EvaIcons.personOutline), showBadge: false),
            CustomNavigationBarItem(icon: Icon(EvaIcons.settings2), showBadge: false),
          ],
          onTap: (index) {
            if (currentTab.currentTab == index) {
              // _scrollController2.animateTo(0,
              //     duration: Duration(milliseconds: 300), curve: Curves.easeOut);
              if (currentTab.currentTab == 0)
                Scrolls.scrollControllerHomePage.animateTo(0,
                    duration: Duration(milliseconds: 300),
                    curve: Curves.easeOut);
            } else {
              currentTab.changeTab(index);
            }
//
          },
        ),
      ),
    );
  }
}
