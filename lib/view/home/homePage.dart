import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:flutter_spinkit/flutter_spinkit.dart';

import 'package:poopak_app/view/home/home_vmodel.dart';
import 'package:poopak_app/view_model/user_vmodel.dart';
import 'design/grid_view_work.dart';
import 'design/home_page_appbar.dart';
import 'design/home_page_list_of_work.dart';
import 'design/home_page_special.dart';

import '../main.dart';
import 'design/home_page_curved_field_category.dart';
import 'home_scroll_controller_and_drawer_key.dart';
import '../../view_model/city_vmodel.dart';
import '../../view_model/product_vmodel.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late AnimationController animationController;

  @override
  void initState() {
    animationController = AnimationController(
        duration: const Duration(milliseconds: 1000), vsync: this);

    getProducts();
    super.initState();
  }

  Future<bool> getProducts() async {
    final products = Provider.of<ProductsVModel>(context, listen: false);
    final cityVModel = Provider.of<CityVModel>(context, listen: false);
    final userVModel = Provider.of<UserVModel>(context, listen: false);

    await userVModel.requestAutoAuth();
    await cityVModel.deleteData();
    final cityResponse = await cityVModel.requestCities();
    await products.deleteProducts();
    if (cityResponse) {
      if (await products.getProducts(cityVModel.selectedCity!)) {
        animationController.forward();
        return true;
      }
      else {
        await cityVModel.deleteData();
        products.changeSpinner();
        return false;
      }
    } else {
      products.changeSpinner();
      return false;
    }
  }

  @override
  void dispose() {
    animationController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final value = Provider.of<ProductsVModel>(context, listen: false);
    print('home page build called');
    return FutureBuilder <bool>(
        future: getProducts(),
        builder: (context, snapshot) {
          switch (snapshot.connectionState) {
            case ConnectionState.waiting:
              return Center(
                child: SpinKitFadingFour(
                    color: Theme
                        .of(context)
                        .colorScheme
                        .primaryVariant),
              );
            default:
              if (value.products.isEmpty) {
                return Center(
                  child: GestureDetector(
                      onTap: () async {
                        setState(() {
                        });
                        await getProducts();
                      },
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.refresh,
                            size: 36,
                          ),
                          Text('خطا در دریافت داده'),
                        ],
                      )),
                );
              } else {
                return RefreshIndicator(
                  color: Theme
                      .of(context)
                      .colorScheme
                      .secondary,
                  onRefresh: () async {
                    await Future.delayed(Duration(milliseconds: 700));
                    setState(() {
                    });
                    await getProducts();
                  },
                  child: FadeTransition(
                    opacity: animationController,
                    child: Stack(
                      children: [
                        Stack(
                          children: [HomePageCurveField(), CategoryHomePage()],
                        ),
                        CustomScrollView(
                          controller: HomeScrollAndDrawerKey
                              .scrollControllerHomePage,
                          physics: AlwaysScrollableScrollPhysics(
                              parent: BouncingScrollPhysics()),
                          slivers: [
                            HomePageAppBar(),
                            SliverToBoxAdapter(
                              child: Container(
                                height: ResponsiveApp().mq.size.height * 0.18,
                              ),
                            ),
                            GridViewWork(),
                            if (value.products.any((elements) =>
                                elements.category.contains("نظافت منزل")))
                              HomePageListOfWork(
                                  value.products, animationController),
                            SliverToBoxAdapter(
                              child: Container(
                                height: 200,
                              ),
                            ),
                            if (value.products.any((element) =>
                                element.category.contains("پیشنهاد ویژه")))
                              HomePageSpecial(value.products
                                  .firstWhere((element) =>
                                  element.category.contains("پیشنهاد ویژه"))
                                  .image)
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }
          }
        });
  }}
