import 'package:auto_route/auto_route.dart';
import 'package:custom_navigation_bar/custom_navigation_bar.dart';
import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inner_drawer/inner_drawer.dart';
import 'package:poopak_app/classes/drawerClass.dart';
import '../view/main.dart';
import 'package:poopak_app/models/ScrollControllers.dart';
import 'package:poopak_app/models/drawer.dart';
import 'package:poopak_app/pages/ContantUsScreen.dart';
import 'package:poopak_app/pages/Payscreen.dart';
import 'package:poopak_app/pages/homePage.dart';
import 'package:poopak_app/providers/CityProvider.dart';
import 'package:poopak_app/providers/ProductService.dart';
import 'package:poopak_app/providers/drawerOffsetProvider.dart';
import 'package:poopak_app/routes/setting_route.gr.dart';
import 'package:poopak_app/services/AuthProvider.dart';
import 'package:provider/provider.dart';

class FPage extends StatefulWidget {
  @override
  _FPageState createState() => _FPageState();
}

class _FPageState extends State<FPage> {
  Widget? drawerScreen;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    ResponsiveApp.setMq(context);
    return CustomDrawer(
      changeDrawerCallBack: changeIndex,
      scaffold: Consumer<DrawerOffsetNotifier>(
        builder: (context, value, child) =>
            value.page == DrawerIndex.HOME ? child! : drawerScreen!,
        child: MultiProvider(
          providers: [
            ChangeNotifierProvider(
              create: (_) => ProductsProvider(),
            ),
            ChangeNotifierProvider(
              create: (_) => CityProvider(),
            ),
          ],
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: AutoTabsScaffold(
              routes: const [HomeRouter(), OrderRouter(), SettingRouter()],
              bottomNavigationBuilder: (context, tabsRouter) {
                return CustomNavigationBar(
                  selectedColor: Theme.of(context).primaryColor,
                  items: [
                    CustomNavigationBarItem(
                        icon: Icon(EvaIcons.home), showBadge: false),
                    CustomNavigationBarItem(
                        icon: Icon(EvaIcons.personOutline), showBadge: false),
                    CustomNavigationBarItem(
                        icon: Icon(EvaIcons.settings2), showBadge: false),
                  ],
                  currentIndex: tabsRouter.activeIndex,
                  onTap: (p0) {
                    if(p0==tabsRouter.activeIndex&&p0==0){
                      Scrolls.scrollControllerHomePage.animateTo(0, duration: Duration(milliseconds: 500), curve: Curves.easeOutExpo);
                      return 0;
                    }
                    else {
                      tabsRouter.setActiveIndex.call(p0);
                    }
                  },
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  void changeIndex(DrawerIndex drawerIndexdata) {
    var drawerIndex = Provider.of<DrawerOffsetNotifier>(context, listen: false);
    if (drawerIndex.page != drawerIndexdata) {
      if (drawerIndexdata == DrawerIndex.HOME) {
        // var firstPageScrollBuilder=Provider.of<PageOffsetAndDrawerNotifier>(context,listen:false);
        drawerScreen = null;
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
