import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:poopak_app/classes/drawerClass.dart';
import 'package:poopak_app/pages/orderPage/OrderPage.dart';
import 'package:poopak_app/pages/orderPage/activeOrders.dart';
import 'package:poopak_app/providers/CurrentTabProvider.dart';
import 'package:poopak_app/providers/FirstPageOffsetProvider.dart';

import 'package:poopak_app/helpers/ScreenSize.dart';
import 'package:poopak_app/providers/CityProvider.dart';
import 'package:poopak_app/providers/ProductService.dart';
import 'package:poopak_app/providers/drawerOffsetProvider.dart';
import 'package:poopak_app/models/ButtonNavigationBar.dart';
import 'package:poopak_app/models/Scaffolds.dart';
import 'package:poopak_app/models/ScrollControllers.dart';
import 'package:poopak_app/models/drawer.dart';
import 'package:poopak_app/pages/ContantUsScreen.dart';
import 'package:poopak_app/pages/Payscreen.dart';
import 'package:poopak_app/pages/SettingPage.dart';
import 'package:poopak_app/pages/homePage.dart';
import 'package:poopak_app/providers/ordersProvider.dart';
import 'package:poopak_app/services/AuthProvider.dart';
import 'package:provider/provider.dart';

class FirstPage extends StatelessWidget {
  Widget drawerScreen = HomePage();

  @override
  Widget build(BuildContext context) {
    Scrolls.scrollControllerHomePage = ScrollController();
    final List<Widget> tabs = [
      MultiProvider(providers: [
        ChangeNotifierProvider(
          create: (_) => ProductsProvider(),
        ),

        ChangeNotifierProvider(
          create: (_) => CityProvider(),
        ),
      ], child: HomePage()),
      OrderPage(),
      SettingPage(),
    ];

    print('first page build called');
    return SafeArea(

      child: CustomDrawer(
          innerDrawerKey: Scrolls.innerDrawerKey,
          scaffold: Scaffold(
            backgroundColor: Theme.of(context).backgroundColor,
              key: ScaffoldKeys.homePageScaffoldKey,
              extendBody: true,
              bottomNavigationBar: Consumer<DrawerOffsetNotifier>(
                builder: (_, value, child) =>
                    value.page == DrawerIndex.HOME ? child! : Container(),
                child: MyNavigationBar(),
              ),
              body: Consumer<DrawerOffsetNotifier>(
                builder: (_, value, __) {
                  return value.page == DrawerIndex.HOME
                      ? Consumer<CurrentTab>(
                          builder: (_, value, __) => tabs[value.currentTab])
                      : drawerScreen;
                },
              )),
          changeDrawerCallBack: changeIndex),
    );
  }

  void changeIndex(DrawerIndex drawerIndexdata, BuildContext context) {
    var drawerIndex = Provider.of<DrawerOffsetNotifier>(context, listen: false);
    if (drawerIndex.page != drawerIndexdata) {
      if (drawerIndexdata == DrawerIndex.HOME) {
        // var firstPageScrollBuilder=Provider.of<PageOffsetAndDrawerNotifier>(context,listen:false);
        drawerScreen = HomePage();
        Scrolls.scrollControllerHomePage = ScrollController();
      } else if (drawerIndexdata == DrawerIndex.Pay) {
        drawerScreen = PayScreen();
      } else {
        drawerScreen = ContantUs();
      }
      drawerIndex.updatePage(drawerIndexdata);
    }
  }
}
