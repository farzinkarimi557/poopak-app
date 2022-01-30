// **************************************************************************
// AutoRouteGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// AutoRouteGenerator
// **************************************************************************

import 'package:auto_route/auto_route.dart' as _i6;
import 'package:flutter/material.dart' as _i12;

import '../model/CategoryItem.dart' as _i14;
import '../model/Products.dart' as _i13;
import '../view/buy/product_peek.dart' as _i1;
import '../view/category/category_page.dart' as _i2;
import '../view/home/home_parent.dart' as _i3;
import '../view/home/homePage.dart' as _i4;
import '../view/order/order_page.dart' as _i5;
import '../view/setting/page/inbox_page.dart' as _i8;
import '../view/setting/page/rules_page.dart' as _i9;
import '../view/setting/page/support_page.dart' as _i10;
import '../view/setting/page/takhfif_page.dart' as _i11;
import '../view/setting/setting_page.dart' as _i7;

class AppRouter extends _i6.RootStackRouter {
  AppRouter([_i12.GlobalKey<_i12.NavigatorState>? navigatorKey])
      : super(navigatorKey);

  @override
  final Map<String, _i6.PageFactory> pagesMap = {
    ProductRouter.name: (routeData) {
      final args = routeData.argsAs<ProductRouterArgs>();
      return _i6.CustomPage<dynamic>(
          routeData: routeData,
          child: _i1.ProductPeek(args.product),
          transitionsBuilder: _i6.TransitionsBuilders.fadeIn,
          opaque: true,
          barrierDismissible: false);
    },
    CategoryRoute.name: (routeData) {
      final args = routeData.argsAs<CategoryRouteArgs>();
      return _i6.MaterialPageX<dynamic>(
          routeData: routeData, child: _i2.CategoryPage(args.category));
    },
    FirstRouter.name: (routeData) {
      return _i6.MaterialPageX<dynamic>(
          routeData: routeData, child: _i3.HomeParent());
    },
    HomeRouter.name: (routeData) {
      return _i6.MaterialPageX<dynamic>(
          routeData: routeData, child: _i4.HomePage());
    },
    OrderRouter.name: (routeData) {
      return _i6.MaterialPageX<dynamic>(
          routeData: routeData, child: _i5.OrderPage());
    },
    SettingRouter.name: (routeData) {
      return _i6.MaterialPageX<dynamic>(
          routeData: routeData, child: const _i6.EmptyRouterPage());
    },
    SettingRoute.name: (routeData) {
      return _i6.CustomPage<dynamic>(
          routeData: routeData,
          child: _i7.SettingPage(),
          opaque: true,
          barrierDismissible: false);
    },
    InboxRoute.name: (routeData) {
      final args = routeData.argsAs<InboxRouteArgs>();
      return _i6.CustomPage<dynamic>(
          routeData: routeData,
          child: _i8.InboxPage(key: args.key, massages: args.massages),
          opaque: true,
          barrierDismissible: false);
    },
    RulesRoute.name: (routeData) {
      final args = routeData.argsAs<RulesRouteArgs>();
      return _i6.CustomPage<dynamic>(
          routeData: routeData,
          child: _i9.RulesPage(args.rules),
          opaque: true,
          barrierDismissible: false);
    },
    SupportRoute.name: (routeData) {
      final args = routeData.argsAs<SupportRouteArgs>();
      return _i6.CustomPage<dynamic>(
          routeData: routeData,
          child: _i10.SupportPage(args.options, args.title),
          opaque: true,
          barrierDismissible: false);
    },
    TakhfifRoute.name: (routeData) {
      final args = routeData.argsAs<TakhfifRouteArgs>();
      return _i6.CustomPage<dynamic>(
          routeData: routeData,
          child: _i11.TakhfifPage(gifts: args.gifts, offs: args.offs),
          opaque: true,
          barrierDismissible: false);
    }
  };

  @override
  List<_i6.RouteConfig> get routes => [
        _i6.RouteConfig(ProductRouter.name, path: 'product'),
        _i6.RouteConfig(CategoryRoute.name, path: 'category'),
        _i6.RouteConfig(FirstRouter.name, path: '/', children: [
          _i6.RouteConfig(HomeRouter.name,
              path: 'home', parent: FirstRouter.name),
          _i6.RouteConfig(OrderRouter.name,
              path: 'order', parent: FirstRouter.name),
          _i6.RouteConfig(SettingRouter.name,
              path: 'setting',
              parent: FirstRouter.name,
              children: [
                _i6.RouteConfig(SettingRoute.name,
                    path: '', parent: SettingRouter.name),
                _i6.RouteConfig(InboxRoute.name,
                    path: 'inbox', parent: SettingRouter.name),
                _i6.RouteConfig(RulesRoute.name,
                    path: 'rule', parent: SettingRouter.name),
                _i6.RouteConfig(SupportRoute.name,
                    path: 'support', parent: SettingRouter.name),
                _i6.RouteConfig(TakhfifRoute.name,
                    path: 'takhfif', parent: SettingRouter.name)
              ])
        ])
      ];
}

/// generated route for [_i1.ProductPeek]
class ProductRouter extends _i6.PageRouteInfo<ProductRouterArgs> {
  ProductRouter({required _i13.ProductItem product})
      : super(name, path: 'product', args: ProductRouterArgs(product: product));

  static const String name = 'ProductRouter';
}

class ProductRouterArgs {
  const ProductRouterArgs({required this.product});

  final _i13.ProductItem product;
}

/// generated route for [_i2.CategoryPage]
class CategoryRoute extends _i6.PageRouteInfo<CategoryRouteArgs> {
  CategoryRoute({required _i14.CategoryItem category})
      : super(name,
            path: 'category', args: CategoryRouteArgs(category: category));

  static const String name = 'CategoryRoute';
}

class CategoryRouteArgs {
  const CategoryRouteArgs({required this.category});

  final _i14.CategoryItem category;
}

/// generated route for [_i3.HomeParent]
class FirstRouter extends _i6.PageRouteInfo<void> {
  const FirstRouter({List<_i6.PageRouteInfo>? children})
      : super(name, path: '/', initialChildren: children);

  static const String name = 'FirstRouter';
}

/// generated route for [_i4.HomePage]
class HomeRouter extends _i6.PageRouteInfo<void> {
  const HomeRouter() : super(name, path: 'home');

  static const String name = 'HomeRouter';
}

/// generated route for [_i5.OrderPage]
class OrderRouter extends _i6.PageRouteInfo<void> {
  const OrderRouter() : super(name, path: 'order');

  static const String name = 'OrderRouter';
}

/// generated route for [_i6.EmptyRouterPage]
class SettingRouter extends _i6.PageRouteInfo<void> {
  const SettingRouter({List<_i6.PageRouteInfo>? children})
      : super(name, path: 'setting', initialChildren: children);

  static const String name = 'SettingRouter';
}

/// generated route for [_i7.SettingPage]
class SettingRoute extends _i6.PageRouteInfo<void> {
  const SettingRoute() : super(name, path: '');

  static const String name = 'SettingRoute';
}

/// generated route for [_i8.InboxPage]
class InboxRoute extends _i6.PageRouteInfo<InboxRouteArgs> {
  InboxRoute({_i12.Key? key, required List<String> massages})
      : super(name,
            path: 'inbox', args: InboxRouteArgs(key: key, massages: massages));

  static const String name = 'InboxRoute';
}

class InboxRouteArgs {
  const InboxRouteArgs({this.key, required this.massages});

  final _i12.Key? key;

  final List<String> massages;
}

/// generated route for [_i9.RulesPage]
class RulesRoute extends _i6.PageRouteInfo<RulesRouteArgs> {
  RulesRoute({required String rules})
      : super(name, path: 'rule', args: RulesRouteArgs(rules: rules));

  static const String name = 'RulesRoute';
}

class RulesRouteArgs {
  const RulesRouteArgs({required this.rules});

  final String rules;
}

/// generated route for [_i10.SupportPage]
class SupportRoute extends _i6.PageRouteInfo<SupportRouteArgs> {
  SupportRoute({required List<dynamic> options, required String title})
      : super(name,
            path: 'support',
            args: SupportRouteArgs(options: options, title: title));

  static const String name = 'SupportRoute';
}

class SupportRouteArgs {
  const SupportRouteArgs({required this.options, required this.title});

  final List<dynamic> options;

  final String title;
}

/// generated route for [_i11.TakhfifPage]
class TakhfifRoute extends _i6.PageRouteInfo<TakhfifRouteArgs> {
  TakhfifRoute({required List<String> gifts, required List<String> offs})
      : super(name,
            path: 'takhfif', args: TakhfifRouteArgs(gifts: gifts, offs: offs));

  static const String name = 'TakhfifRoute';
}

class TakhfifRouteArgs {
  const TakhfifRouteArgs({required this.gifts, required this.offs});

  final List<String> gifts;

  final List<String> offs;
}
