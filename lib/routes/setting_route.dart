import 'package:auto_route/auto_route.dart';
import 'package:poopak_app/pages/AutoScaffoldPage.dart';

import 'package:poopak_app/pages/CategoryList.dart';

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

    CustomRoute(
      path: "product",
      name: 'productRouter',
      page: ProductPeek,
      transitionsBuilder: TransitionsBuilders.fadeIn,
    ),
    AutoRoute(
      page: FPage,
      name: "firstRouter",
      initial: true,
      path: "/",
      children: [
        AutoRoute(
          path: "home",
          page: EmptyRouterPage,
          name: "homeRouter",
          children: [
            AutoRoute(
                page: CategoryList, path: "categoty", name: "categotyRouter"),
            AutoRoute(path: "", page: HomePage),
          ],
        ),
        AutoRoute(page: OrderPage, path: "order", name: "orderRouter"),
        AutoRoute(
            path: "setting",
            name: "settingRouter",
            page: EmptyRouterPage,
            children: [
              CustomRoute(
                path: "",
                page: SettingPage,
              ),
              CustomRoute(path: "inbox", page: InboxPage),
              CustomRoute(path: "rule", page: RulesPage),
              CustomRoute(path: "support", page: SupportPage),
              CustomRoute(path: "takhfif", page: TakhfifPage)
            ]),
      ],
    ),
  ],
)
class $AppRouter {}
