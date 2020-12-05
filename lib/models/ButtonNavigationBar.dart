import 'package:custom_navigation_bar/custom_navigation_bar.dart';
import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'file:///I:/pflutter/poopak_app/lib/providers/CurrentTabProvider.dart';
import 'package:poopak_app/models/ScrollControllers.dart';
import 'package:provider/provider.dart';

class MyNavigationBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var currentTab = Provider.of<CurrentTab>(context,listen: false);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Consumer<CurrentTab>(
        builder:(context, value, child) =>  CustomNavigationBar(

          borderRadius: const Radius.circular(15),
          isFloating: true,
          currentIndex: currentTab.currentTab,
          scaleFactor: 0.5,
          iconSize: 28,
          strokeColor:  Theme.of(context).accentColor,
          selectedColor: Theme.of(context).accentColor,
          items:  [
            CustomNavigationBarItem(icon: EvaIcons.home,showBadge: false),
            CustomNavigationBarItem(icon: EvaIcons.personOutline,showBadge: false),

            CustomNavigationBarItem(icon: EvaIcons.settings2,showBadge: false),
          ],
          onTap: (index) {
            if (currentTab.currentTab == index) {
              // _scrollController2.animateTo(0,
              //     duration: Duration(milliseconds: 300), curve: Curves.easeOut);
              if (currentTab.currentTab == 0)
                Scrolls.scrollControllerHomePage.animateTo(0,
                    duration: Duration(milliseconds: 300), curve: Curves.easeOut);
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
