// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouteGenerator
// **************************************************************************

import 'package:auto_route/auto_route.dart' as _i1;
import 'package:flutter/material.dart' as _i7;

import '../pages/setting_page/inbox_page.dart' as _i3;
import '../pages/setting_page/rules_page.dart' as _i4;
import '../pages/setting_page/support.dart' as _i5;
import '../pages/setting_page/takhfif_page.dart' as _i6;
import '../pages/SettingPage.dart' as _i2;

class SettingRoute extends _i1.RootStackRouter {
  SettingRoute();

  @override
  final Map<String, _i1.PageFactory> pagesMap = {
    SettingPageRoute.name: (entry) {
      return _i1.MaterialPageX(
          entry: entry,
          child: _i2.SettingPage(),
          maintainState: true,
          fullscreenDialog: false);
    },
    InboxPageRoute.name: (entry) {
      var args = entry.routeData.argsAs<InboxPageRouteArgs>();
      return _i1.MaterialPageX(

          entry: entry,
          child: _i3.InboxPage(args.massages),
          maintainState: true,
          fullscreenDialog: false);
    },
    RulesPageRoute.name: (entry) {
      var args = entry.routeData.argsAs<RulesPageRouteArgs>();
      return _i1.MaterialPageX(
          entry: entry,
          child: _i4.RulesPage(args.rules),
          maintainState: true,
          fullscreenDialog: false);
    },
    SupportPageRoute.name: (entry) {
      var args = entry.routeData.argsAs<SupportPageRouteArgs>();
      return _i1.MaterialPageX(
          entry: entry,
          child: _i5.SupportPage(args.options),
          maintainState: true,
          fullscreenDialog: false);
    },
    TakhfifPageRoute.name: (entry) {
      var args = entry.routeData
          .argsAs<TakhfifPageRouteArgs>(orElse: () => TakhfifPageRouteArgs());
      return _i1.MaterialPageX(
          entry: entry,
          child: _i6.TakhfifPage(gifts: args.gifts, offs: args.offs),
          maintainState: true,
          fullscreenDialog: false);
    }
  };

  @override
  List<_i1.RouteConfig> get routes => [
        _i1.RouteConfig(SettingPageRoute.name,
            path: '/', fullMatch: false, usesTabsRouter: false),
        _i1.RouteConfig(InboxPageRoute.name,
            path: '/inbox-page', fullMatch: false, usesTabsRouter: false),
        _i1.RouteConfig(RulesPageRoute.name,
            path: '/rules-page', fullMatch: false, usesTabsRouter: false),
        _i1.RouteConfig(SupportPageRoute.name,
            path: '/support-page', fullMatch: false, usesTabsRouter: false),
        _i1.RouteConfig(TakhfifPageRoute.name,
            path: '/takhfif-page', fullMatch: false, usesTabsRouter: false)
      ];
}

class SettingPageRoute extends _i1.PageRouteInfo {
  const SettingPageRoute() : super(name, path: '/');

  static const String name = 'SettingPageRoute';
}

class InboxPageRoute extends _i1.PageRouteInfo<InboxPageRouteArgs> {
  InboxPageRoute({required this.massages})
      : super(name,
            path: '/inbox-page', args: InboxPageRouteArgs(massages: massages));

  final List<String> massages;

  static const String name = 'InboxPageRoute';
}

class InboxPageRouteArgs {
  const InboxPageRouteArgs({required this.massages});

  final List<String> massages;
}

class RulesPageRoute extends _i1.PageRouteInfo<RulesPageRouteArgs> {
  RulesPageRoute({required this.rules})
      : super(name,
            path: '/rules-page', args: RulesPageRouteArgs(rules: rules));

  final String rules;

  static const String name = 'RulesPageRoute';
}

class RulesPageRouteArgs {
  const RulesPageRouteArgs({required this.rules});

  final String rules;
}

class SupportPageRoute extends _i1.PageRouteInfo<SupportPageRouteArgs> {
  SupportPageRoute({required this.options})
      : super(name,
            path: '/support-page',
            args: SupportPageRouteArgs(options: options));

  final List<dynamic> options;

  static const String name = 'SupportPageRoute';
}

class SupportPageRouteArgs {
  const SupportPageRouteArgs({required this.options});

  final List<dynamic> options;
}

class TakhfifPageRoute extends _i1.PageRouteInfo<TakhfifPageRouteArgs> {
  TakhfifPageRoute({@_i7.required this.gifts, @_i7.required this.offs})
      : super(name,
            path: '/takhfif-page',
            args: TakhfifPageRouteArgs(gifts: gifts, offs: offs));

  final List<String>? gifts;

  final List<String>? offs;

  static const String name = 'TakhfifPageRoute';
}

class TakhfifPageRouteArgs {
  const TakhfifPageRouteArgs(
      {@_i7.required this.gifts, @_i7.required this.offs});

  final List<String>? gifts;

  final List<String>? offs;
}
