import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:poopak_app/pages/SettingPage.dart';
import 'package:poopak_app/pages/setting_page/inbox_page.dart';
import 'package:poopak_app/pages/setting_page/rules_page.dart';
import 'package:poopak_app/pages/setting_page/support.dart';
import 'package:poopak_app/pages/setting_page/takhfif_page.dart';

@MaterialAutoRouter(
  routes: <AutoRoute>[
    AutoRoute(page: SettingPage, initial: true),
    AutoRoute(page: InboxPage),
    AutoRoute(page: RulesPage),
    AutoRoute(page: SupportPage),
    AutoRoute(page: TakhfifPage),



  ],
)
class $SettingRoute {}
