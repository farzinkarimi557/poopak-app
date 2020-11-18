import 'package:flutter/material.dart';
import 'package:poopak_app/classes/drawerClass.dart';
import 'package:poopak_app/helpers/CurrentTabProvider.dart';
import 'package:poopak_app/helpers/FirstPageOffsetProvider.dart';
import 'package:poopak_app/helpers/ScreenSize.dart';
import 'package:poopak_app/helpers/drawerOffsetProvider.dart';
import 'package:poopak_app/models/ButtonNavigationBar.dart';
import 'package:poopak_app/models/Scaffolds.dart';
import 'package:poopak_app/models/ScrollControllers.dart';
import 'package:poopak_app/models/drawer.dart';
import 'package:poopak_app/pages/ContantUsScreen.dart';
import 'package:poopak_app/pages/OrderPage.dart';
import 'package:poopak_app/pages/Payscreen.dart';
import 'package:poopak_app/pages/SettingPage.dart';
import 'package:poopak_app/pages/homePage.dart';
import 'package:provider/provider.dart';

class FirstPage extends StatefulWidget {
  @override
  _FirstPageState createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  Widget drawerScreen;
  final List<Widget> tabs = [
    SettingPage(),
    OrderPage(),
    MultiProvider(providers: [

      ChangeNotifierProvider(
        create: (context) => PageOffsetAndDrawerNotifier(),
      )
    ], child: HomePage())
  ];

  @override
  void initState() {
    Scrolls.scrollControllerHomePage=ScrollController();
    drawerScreen=HomePage();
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
    var drawerIndex=Provider.of<DrawerOffsetNotifier>(context,listen: false);

    var currentTab = Provider.of<CurrentTab>(context,listen: false);
    return Consumer<CurrentTab>(
      builder: (context, notifier, child) => CustomDrawer(
          innerDrawerKey: Scrolls.innerDrawerKey,
          scaffold: Scaffold(
            key: ScaffoldKeys.homePageScaffoldKey,
            extendBody: true,
      bottomNavigationBar: MyNavigationBar(),
      body:drawerIndex.page==DrawerIndex.HOME? tabs[currentTab.currentTab]:drawerScreen),
      changeDrawerCallBack:changeIndex
        ),
    );
  }
  void changeIndex(DrawerIndex drawerIndexdata) {
    var drawerIndex=Provider.of<DrawerOffsetNotifier>(context,listen: false);
    if (drawerIndex.page != drawerIndexdata) {
      drawerIndex.updatePage( drawerIndexdata);
      if (drawerIndex.page == DrawerIndex.HOME) {
        // var firstPageScrollBuilder=Provider.of<PageOffsetAndDrawerNotifier>(context,listen:false);
        setState(() {
          drawerScreen =  HomePage();
          Scrolls.scrollControllerHomePage=ScrollController();
        });
      } else if (drawerIndex.page == DrawerIndex.Pay) {
        setState(() {
          drawerScreen = PayScreen();
        });
      } else {
        setState(() {
          drawerScreen= ContantUs();
        });
      }
    }
  }
}
