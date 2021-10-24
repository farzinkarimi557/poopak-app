import 'package:auto_route/auto_route.dart';
import 'package:poopak_app/pages/FirstPage.dart';
import 'package:poopak_app/pages/ProductPeek.dart';
import 'package:poopak_app/pages/SettingPage.dart';
import 'package:poopak_app/pages/homePage.dart';
import 'package:poopak_app/pages/orderPage/OrderPage.dart';
import 'package:poopak_app/pages/setting_page/inbox_page.dart';
import 'package:poopak_app/pages/setting_page/rules_page.dart';
import 'package:poopak_app/pages/setting_page/support.dart';
import 'package:poopak_app/pages/setting_page/takhfif_page.dart';

@MaterialAutoRouter(
  routes: <AutoRoute>[
    AutoRoute(
      page: FirstPage,
      name: "firstRouter",
      initial: true,
      path: "/",
      children: [
        AutoRoute(
          path: "home",
          page: EmptyRouterPage,
          name: "homeRouter",
          children: [
            AutoRoute(path: "", page: HomePage),
            AutoRoute(name: 'productPeek', page: ProductPeek),
          ],
        ),
        AutoRoute(
            path: "setting",
            name: "settingRouter",
            page: EmptyRouterPage,
            children: [
              AutoRoute(
                path: "",
                page: SettingPage,
              ),
              AutoRoute(path: "settingId", page: InboxPage )
            ]),
      ],
    ),

    AutoRoute(page: OrderPage,path: "order",name: "orderRouter"),
  ],
)
class $AppRouter {}
