import 'dart:ui';

import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inner_drawer/inner_drawer.dart';
import 'package:poopak_app/classes/drawerClass.dart';
import '../view/main.dart';
import 'package:poopak_app/providers/drawerOffsetProvider.dart';
import 'package:poopak_app/models/CustomShowDialog.dart';
import 'package:poopak_app/models/Design/CircleAvatarDrawer.dart';
import 'package:poopak_app/models/Scaffolds.dart';
import 'package:poopak_app/models/ScrollControllers.dart';
import 'package:poopak_app/services/AuthProvider.dart';
import 'package:provider/provider.dart';

class CustomDrawer extends StatelessWidget {
  CustomDrawer(
      {required this.scaffold,

      required this.changeDrawerCallBack});

  final Function changeDrawerCallBack;
  final Widget scaffold;

  @override
  Widget build(BuildContext context) {
    var userService = Provider.of<UserServices>(context, listen: false);

    var drawerOffset =
        Provider.of<DrawerOffsetNotifier>(context, listen: false);
    return InnerDrawer(
      rightAnimationType: InnerDrawerAnimation.quadratic,
      key: Scrolls.innerDrawerKey,
      swipeChild: true,
      offset: IDOffset.only(right: 0.2),
      onDragUpdate: (double offset, index) {
        drawerOffset.updateOffset(offset);
      },
      backgroundDecoration: BoxDecoration(
        color: Colors.white,
      ),
      colorTransitionScaffold: Colors.transparent,
      colorTransitionChild: Colors.grey[200],
      boxShadow: [
        BoxShadow(
            color: Colors.grey.shade400, offset: Offset(1, 5), blurRadius: 10)
      ],
      scale: IDOffset.horizontal(0.95),
      rightChild: Directionality(
        textDirection: TextDirection.rtl,

        child: ChangeNotifierProvider.value(
            value: userService, child: DrawerDesign(changeDrawerCallBack)),
      ),
      onTapClose: true,
      borderRadius: 35,
      scaffold: scaffold,
    );
  }
}

class DrawerDesign extends StatelessWidget {
  DrawerDesign(this.changeDrawerCallBack);

  final changeDrawerCallBack;
  final List<DrawerList> drawerList = <DrawerList>[
    DrawerList(

      index: DrawerIndex.HOME,
      labelName: 'صفحه ی اصلی',
      icon: Icon(Icons.home),
    ),
    DrawerList(
      index: DrawerIndex.Pay,
      labelName: 'صفحه ی پرداخت',
      icon: Icon(EvaIcons.creditCard),
    ),
    DrawerList(
      index: DrawerIndex.Share,
      labelName: 'دعوت از دوستان',
      icon: Icon(EvaIcons.peopleOutline),
    ),
    DrawerList(
      index: DrawerIndex.ContactUs,
      labelName: 'ارتباط با ما',
      icon: Icon(Icons.headset_mic),
    ),
    DrawerList(
      index: DrawerIndex.About,
      labelName: 'درباره ی ما',
      icon: Icon(EvaIcons.info),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Container(
            padding: EdgeInsets.only(top: 10),
            height: ResponsiveApp().mq.size.height - 50,
            child: ListView(
              children: [
                Consumer<UserServices>(
                  builder: (_, value, __) => AnimatedSwitcher(
                      duration: Duration(
                        milliseconds: 500,
                      ),
                      transitionBuilder: (child, animation) => FadeTransition(
                            opacity: animation,
                            child: child,
                          ),
                      child: value.isAuthenticated
                          ? AuthedDrawer()
                          : AuthDrawer()),
                ),
                SizedBox(
                  height: 10,
                ),
                Container(
                    height: 400,
                    child: ListView.builder(
                      physics: NeverScrollableScrollPhysics(),
                      itemCount: drawerList.length,
                      itemBuilder: (context, index) {
                        return drawerItem(
                            drawerList[index], context, changeDrawerCallBack);
                      },
                    )),
                ListTile(
                  leading: Icon(
                    EvaIcons.logOutOutline,
                    color: Colors.red[700],
                  ),
                  title: Text('خروج از حساب کاربری',style: Theme.of(context).textTheme.headline1,),
                ),
                ListTile(
                  leading: Icon(
                    EvaIcons.powerOutline,
                    color: Colors.red[700],
                  ),
                  title: Text('خروج از برنامه',style: Theme.of(context).textTheme.headline1,),
                ),
              ],
            )),
      ),
    );
  }
}

Widget drawerItem(
    DrawerList listData, BuildContext context, Function callback) {
  var drawerOffset = Provider.of<DrawerOffsetNotifier>(context, listen: false);
  return Container(
    height: 65,
    width: 180,
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        splashColor: Colors.grey.withOpacity(0.1),
        highlightColor: Colors.transparent,
        onTap: () {
          callback(listData.index);
          Scrolls.innerDrawerKey.currentState!
              .toggle(direction: InnerDrawerDirection.end);
        },
        child: Stack(
          children: <Widget>[
            Container(
                padding: const EdgeInsets.only(top: 8.0, bottom: 8.0),
                child: buildIconWidgets(context, listData)),
            Consumer<DrawerOffsetNotifier>(
                builder: (_, notifier, child) {
                  return drawerOffset.page == listData.index
                      ? Transform(
                          transform: Matrix4.translationValues(
                              (ResponsiveApp().mq.size.width * 0.55) -
                                  (notifier.offset *
                                      ResponsiveApp().mq.size.width /
                                      2),
                              0.0,
                              0.0),
                          child: child,
                        )
                      : const SizedBox();
                },
                child: blueBoxAroundSelceted(context))
          ],
        ),
      ),
    ),
  );
}

Widget blueBoxAroundSelceted(BuildContext context) {
  return Padding(
    padding: EdgeInsets.only(top: 8, bottom: 8),
    child: Container(
      width: ResponsiveApp().mq.size.width * 0.5,
      height: 46,
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(0.2),
        borderRadius: new BorderRadius.only(
          topLeft: Radius.circular(28),
          topRight: Radius.circular(0),
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(0),
        ),
      ),
    ),
  );
}

Widget buildIconWidgets(BuildContext context, DrawerList listData) {
  var drawerOffset = Provider.of<DrawerOffsetNotifier>(context, listen: false);

  return Row(
    children: <Widget>[
      Container(
        width: 6.0,
        height: 46.0,
      ),
      const Padding(
        padding: EdgeInsets.all(4.0),
      ),
      const SizedBox(height: 8),
      Consumer<DrawerOffsetNotifier>(
        builder: (_, __, ___) => listData.isAssetsImage
            ? Container(
                width: 24,
                height: 24,
                child: Image.asset(listData.imageName,
                    color: drawerOffset.page == listData.index
                        ? Colors.blue
                        : Theme.of(context).accentColor),
              )
            : Icon(listData.icon.icon,
                color: drawerOffset.page == listData.index
                    ? Colors.blue
                    : Theme.of(context).accentColor),
      ),
      const SizedBox(
        width: 2,
      ),
      Consumer<DrawerOffsetNotifier>(
        builder: (_, __, ___) => Text(
          listData.labelName,
          style: TextStyle(
            fontWeight: FontWeight.w500,
            fontSize: 12,
            color: drawerOffset.page == listData.index
                ? Colors.blue
                : Theme.of(context).accentColor,
          ),
          textAlign: TextAlign.left,
        ),
      ),
    ],
  );
}
