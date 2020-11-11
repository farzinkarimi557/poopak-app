import 'package:custom_navigation_bar/custom_navigation_bar.dart';
import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inner_drawer/inner_drawer.dart';
import 'package:poopak_app/helpers/CurrentTabProvider.dart';
import 'package:poopak_app/helpers/FirstPageOffsetProvider.dart';
import 'package:poopak_app/helpers/ScreenSize.dart';
import 'package:poopak_app/helpers/pathRender.dart';
import 'package:poopak_app/models/ButtonNavigationBar.dart';
import 'package:poopak_app/models/Design/FirstPageDesign.dart';
import 'package:poopak_app/models/ScrollControllers.dart';
import 'package:poopak_app/models/appbar.dart';
import 'package:poopak_app/models/drawer.dart';
import 'package:poopak_app/pages/OrderPage.dart';
import 'package:poopak_app/pages/SettingPage.dart';
import 'package:poopak_app/pages/homePage.dart';
import 'package:provider/provider.dart';

class FirstPage extends StatefulWidget {
  @override
  _FirstPageState createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  final List tabs = [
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
    var currentTab = Provider.of<CurrentTab>(context,listen: false);
    return Consumer<CurrentTab>(
      builder: (context, notifier, child) => CustomDrawer(
        innerDrawerKey: Scrolls.innerDrawerKey,
        scaffold: Scaffold(
          extendBody: true,
            bottomNavigationBar: MyNavigationBar(),
            body: tabs[currentTab.currentTab]),
      ),
    );
  }
}
