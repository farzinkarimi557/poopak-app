import 'package:flutter/material.dart';
import 'package:poopak_app/classes/drawerClass.dart';
import 'file:///I:/pflutter/poopak_app/lib/providers/CurrentTabProvider.dart';
import 'file:///I:/pflutter/poopak_app/lib/providers/FirstPageOffsetProvider.dart';
import 'package:poopak_app/helpers/ScreenSize.dart';
import 'package:poopak_app/models/Products.dart';
import 'package:poopak_app/providers/drawerOffsetProvider.dart';
import 'package:poopak_app/models/ButtonNavigationBar.dart';
import 'package:poopak_app/models/Scaffolds.dart';
import 'package:poopak_app/models/ScrollControllers.dart';
import 'package:poopak_app/models/drawer.dart';
import 'package:poopak_app/pages/ContantUsScreen.dart';
import 'package:poopak_app/pages/OrderPage.dart';
import 'package:poopak_app/pages/Payscreen.dart';
import 'package:poopak_app/pages/SettingPage.dart';
import 'package:poopak_app/pages/homePage.dart';
import 'package:poopak_app/providers/getFirstPageService.dart';
import 'package:provider/provider.dart';

class FirstPage extends StatefulWidget {
  @override
  _FirstPageState createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  Widget drawerScreen;
  final List<Widget> tabs = [
    MultiProvider(providers: [
      ChangeNotifierProvider(
        create: (context) => PageOffsetAndDrawerNotifier(),
      ),
    ], child: HomePage()),
    OrderPage(),
    SettingPage(),
  ];

  @override
  void initState() {
    Scrolls.scrollControllerHomePage = ScrollController();
    drawerScreen = HomePage();
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    ScreenSize.width = MediaQuery.of(context).size.width;
    ScreenSize.height = MediaQuery.of(context).size.height;
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    var drawerIndex = Provider.of<DrawerOffsetNotifier>(context, listen: false);
    print('first page build called');
    return CustomDrawer(
        innerDrawerKey: Scrolls.innerDrawerKey,
        scaffold: Scaffold(
            key: ScaffoldKeys.homePageScaffoldKey,
            extendBody: true,
            bottomNavigationBar: Consumer<DrawerOffsetNotifier>(
              builder: (context, value, child) =>
                  drawerIndex.page == DrawerIndex.HOME ? child : Container(),
              child: MyNavigationBar(),
            ),
            body: Consumer<DrawerOffsetNotifier>(
              builder: (context, value, child) {
                return drawerIndex.page == DrawerIndex.HOME
                    ? Consumer<CurrentTab>(
                        builder: (context, value, child) =>
                            tabs[value.currentTab])
                    : drawerScreen;
              },
            )),
        changeDrawerCallBack: changeIndex);
  }

  void changeIndex(DrawerIndex drawerIndexdata) {
    var drawerIndex = Provider.of<DrawerOffsetNotifier>(context, listen: false);
    if (drawerIndex.page != drawerIndexdata) {
      drawerIndex.updatePage(drawerIndexdata);
      if (drawerIndex.page == DrawerIndex.HOME) {
        // var firstPageScrollBuilder=Provider.of<PageOffsetAndDrawerNotifier>(context,listen:false);
        drawerScreen = HomePage();
        Scrolls.scrollControllerHomePage = ScrollController();
      } else if (drawerIndex.page == DrawerIndex.Pay) {
        drawerScreen = PayScreen();
      } else {
        drawerScreen = ContantUs();
      }
    }
  }
}
