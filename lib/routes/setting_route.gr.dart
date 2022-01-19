// **************************************************************************
// AutoRouteGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouteGenerator
// **************************************************************************

import 'package:auto_route/auto_route.dart' as _i3;
import 'package:flutter/material.dart' as _i12;

import '../classes/CategoryItem.dart' as _i14;
import '../classes/Products.dart' as _i13;
import '../pages/AutoScaffoldPage.dart' as _i2;
import '../pages/CategoryList.dart' as _i5;
import '../pages/homePage.dart' as _i6;
import '../pages/orderPage/OrderPage.dart' as _i4;
import '../pages/ProductPeek.dart' as _i1;
import '../pages/setting_page/inbox_page.dart' as _i8;
import '../pages/setting_page/rules_page.dart' as _i9;
import '../pages/setting_page/support.dart' as _i10;
import '../pages/setting_page/takhfif_page.dart' as _i11;
import '../pages/SettingPage.dart' as _i7;

class AppRouter extends _i3.RootStackRouter {
  AppRouter([_i12.GlobalKey<_i12.NavigatorState>? navigatorKey])
      : super(navigatorKey);

  @override
  final Map<String, _i3.PageFactory> pagesMap = {
    ProductRouter.name: (routeData) {
      final args = routeData.argsAs<ProductRouterArgs>();
      return _i3.CustomPage<dynamic>(
          routeData: routeData,
          child: _i1.ProductPeek(args.product),
          transitionsBuilder: _i3.TransitionsBuilders.fadeIn,
          opaque: true,
          barrierDismissible: false);
    },
    FirstRouter.name: (routeData) {
      return _i3.MaterialPageX<dynamic>(
          routeData: routeData, child: _i2.FPage());
    },
    HomeRouter.name: (routeData) {
      return _i3.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i3.EmptyRouterPage());
    },
    OrderRouter.name: (routeData) {
      return _i3.MaterialPageX<dynamic>(
          routeData: routeData, child: _i4.OrderPage());
    },
    SettingRouter.name: (routeData) {
      return _i3.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i3.EmptyRouterPage());
    },
    CategotyRouter.name: (routeData) {
      final args = routeData.argsAs<CategotyRouterArgs>();
      return _i3.MaterialPageX<dynamic>(
          routeData: routeData, child: _i5.CategoryList(args.category));
    },
    HomePageRoute.name: (routeData) {
      return _i3.MaterialPageX<dynamic>(
          routeData: routeData, child: _i6.HomePage());
    },
    SettingPageRoute.name: (routeData) {
      return _i3.CustomPage<dynamic>(
          routeData: routeData,
          child: _i7.SettingPage(),
          opaque: true,
          barrierDismissible: false);
    },
    InboxPageRoute.name: (routeData) {
      final args = routeData.argsAs<InboxPageRouteArgs>();
      return _i3.CustomPage<dynamic>(
          routeData: routeData,
          child: _i8.InboxPage(key: args.key, massages: args.massages),
          opaque: true,
          barrierDismissible: false);
    },
    RulesPageRoute.name: (routeData) {
      final args = routeData.argsAs<RulesPageRouteArgs>();
      return _i3.CustomPage<dynamic>(
          routeData: routeData,
          child: _i9.RulesPage(args.rules),
          opaque: true,
          barrierDismissible: false);
    },
    SupportPageRoute.name: (routeData) {
      final args = routeData.argsAs<SupportPageRouteArgs>();
      return _i3.CustomPage<dynamic>(
          routeData: routeData,
          child: _i10.SupportPage(args.options, args.title),
          opaque: true,
          barrierDismissible: false);
    },
    TakhfifPageRoute.name: (routeData) {
      final args = routeData.argsAs<TakhfifPageRouteArgs>();
      return _i3.CustomPage<dynamic>(
          routeData: routeData,
          child: _i11.TakhfifPage(gifts: args.gifts, offs: args.offs),
          opaque: true,
          barrierDismissible: false);
    }
  };

  @override
  List<_i3.RouteConfig> get routes => [
        _i3.RouteConfig(ProductRouter.name, path: 'product'),
        _i3.RouteConfig(FirstRouter.name, path: '/', children: [
          _i3.RouteConfig(HomeRouter.name,
              path: 'home',
              parent: FirstRouter.name,
              children: [
                _i3.RouteConfig(CategotyRouter.name,
                    path: 'categoty', parent: HomeRouter.name),
                _i3.RouteConfig(HomePageRoute.name,
                    path: '', parent: HomeRouter.name)
              ]),
          _i3.RouteConfig(OrderRouter.name,
              path: 'order', parent: FirstRouter.name),
          _i3.RouteConfig(SettingRouter.name,
              path: 'setting',
              parent: FirstRouter.name,
              children: [
                _i3.RouteConfig(SettingPageRoute.name,
                    path: '', parent: SettingRouter.name),
                _i3.RouteConfig(InboxPageRoute.name,
                    path: 'inbox', parent: SettingRouter.name),
                _i3.RouteConfig(RulesPageRoute.name,
                    path: 'rule', parent: SettingRouter.name),
                _i3.RouteConfig(SupportPageRoute.name,
                    path: 'support', parent: SettingRouter.name),
                _i3.RouteConfig(TakhfifPageRoute.name,
                    path: 'takhfif', parent: SettingRouter.name)
              ])
        ])
      ];
}

/// generated route for [_i1.ProductPeek]
class ProductRouter extends _i3.PageRouteInfo<ProductRouterArgs> {
  ProductRouter({required _i13.ProductItem product})
      : super(name, path: 'product', args: ProductRouterArgs(product: product));

  static const String name = 'ProductRouter';
}

class ProductRouterArgs {
  const ProductRouterArgs({required this.product});

  final _i13.ProductItem product;
}

/// generated route for [_i2.FPage]
class FirstRouter extends _i3.PageRouteInfo<void> {
  const FirstRouter({List<_i3.PageRouteInfo>? children})
      : super(name, path: '/', initialChildren: children);

  static const String name = 'FirstRouter';
}

/// generated route for [_i3.EmptyRouterPage]
class HomeRouter extends _i3.PageRouteInfo<void> {
  const HomeRouter({List<_i3.PageRouteInfo>? children})
      : super(name, path: 'home', initialChildren: children);

  static const String name = 'HomeRouter';
}

/// generated route for [_i4.OrderPage]
class OrderRouter extends _i3.PageRouteInfo<void> {
  const OrderRouter() : super(name, path: 'order');

  static const String name = 'OrderRouter';
}

/// generated route for [_i3.EmptyRouterPage]
class SettingRouter extends _i3.PageRouteInfo<void> {
  const SettingRouter({List<_i3.PageRouteInfo>? children})
      : super(name, path: 'setting', initialChildren: children);

  static const String name = 'SettingRouter';
}

/// generated route for [_i5.CategoryList]
class CategotyRouter extends _i3.PageRouteInfo<CategotyRouterArgs> {
  CategotyRouter({required _i14.CategoryItem category})
      : super(name,
            path: 'categoty', args: CategotyRouterArgs(category: category));

  static const String name = 'CategotyRouter';
}

class CategotyRouterArgs {
  const CategotyRouterArgs({required this.category});

  final _i14.CategoryItem category;
}

/// generated route for [_i6.HomePage]
class HomePageRoute extends _i3.PageRouteInfo<void> {
  const HomePageRoute() : super(name, path: '');

  static const String name = 'HomePageRoute';
}

/// generated route for [_i7.SettingPage]
class SettingPageRoute extends _i3.PageRouteInfo<void> {
  const SettingPageRoute() : super(name, path: '');

  static const String name = 'SettingPageRoute';
}

/// generated route for [_i8.InboxPage]
class InboxPageRoute extends _i3.PageRouteInfo<InboxPageRouteArgs> {
  InboxPageRoute({_i12.Key? key, required List<String> massages})
      : super(name,
            path: 'inbox',
            args: InboxPageRouteArgs(key: key, massages: massages));

  static const String name = 'InboxPageRoute';
}

class InboxPageRouteArgs {
  const InboxPageRouteArgs({this.key, required this.massages});

  final _i12.Key? key;

  final List<String> massages;
}

/// generated route for [_i9.RulesPage]
class RulesPageRoute extends _i3.PageRouteInfo<RulesPageRouteArgs> {
  RulesPageRoute({required String rules})
      : super(name, path: 'rule', args: RulesPageRouteArgs(rules: rules));

  static const String name = 'RulesPageRoute';
}

class RulesPageRouteArgs {
  const RulesPageRouteArgs({required this.rules});

  final String rules;
}

/// generated route for [_i10.SupportPage]
class SupportPageRoute extends _i3.PageRouteInfo<SupportPageRouteArgs> {
  SupportPageRoute({required List<dynamic> options, required String title})
      : super(name,
            path: 'support',
            args: SupportPageRouteArgs(options: options, title: title));

  static const String name = 'SupportPageRoute';
}

class SupportPageRouteArgs {
  const SupportPageRouteArgs({required this.options, required this.title});

  final List<dynamic> options;

  final String title;
}

/// generated route for [_i11.TakhfifPage]
class TakhfifPageRoute extends _i3.PageRouteInfo<TakhfifPageRouteArgs> {
  TakhfifPageRoute({required List<String> gifts, required List<String> offs})
      : super(name,
            path: 'takhfif',
            args: TakhfifPageRouteArgs(gifts: gifts, offs: offs));

  static const String name = 'TakhfifPageRoute';
}

class TakhfifPageRouteArgs {
  const TakhfifPageRouteArgs({required this.gifts, required this.offs});

  final List<String> gifts;

  final List<String> offs;
}
