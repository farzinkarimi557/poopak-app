import 'dart:ui';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_inner_drawer/inner_drawer.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:poopak_app/classes/Products.dart';
import 'package:poopak_app/routes/setting_route.gr.dart';

import '../view/main.dart';
import 'package:poopak_app/models/Design/FirstPageDesign.dart';
import 'package:poopak_app/models/ScrollControllers.dart';
import 'package:poopak_app/pages/ProductPeek.dart';
import 'package:poopak_app/providers/CityProvider.dart';
import 'package:poopak_app/providers/FirstPageOffsetProvider.dart';
import 'package:poopak_app/providers/ProductService.dart';
import 'package:poopak_app/services/AuthProvider.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late AnimationController animationController;

  @override
  void initState() {
    super.initState();
    Scrolls.scrollControllerHomePage = ScrollController();

    animationController = AnimationController(
        duration: const Duration(milliseconds: 2000), vsync: this);
  }

  @override
  void didChangeDependencies() async {
    super.didChangeDependencies();
    var products = Provider.of<ProductsProvider>(context, listen: false);
    var city = Provider.of<CityProvider>(context, listen: false);

    city
        .getCities()
        .then((value) => products.listProducts.isEmpty
            ? products.getProducts().then((value) {
                animationController.forward().catchError((e) {
                });
              })
            : animationController.forward())
        .catchError((e) {
      print(e);
    });
  }

  @override
  void dispose() {
    animationController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var products = Provider.of<ProductsProvider>(context, listen: false);
    print('home page build called');

    return Container(
      child: Consumer<ProductsProvider>(builder: (_, value, __) {
        if (value.showSpinner) {
          return Center(
            child: SpinKitFadingFour(color: Colors.grey),
          );
        } else {
          return value.listProducts.isEmpty
              ? Center(
                  child: GestureDetector(
                      onTap: () async {
                        await value.getProducts();
                      },
                      child: Text('خطا')),
                )
              : Stack(
                  children: [
                    ChangeNotifierProvider(
                        create: (_) => PageOffsetAndDrawerNotifier(),
                        child: FirstPageImage1()),
                    CustomScrollView(
                      controller: Scrolls.scrollControllerHomePage,
                      physics: AlwaysScrollableScrollPhysics(
                          parent: BouncingScrollPhysics()),
                      slivers: [
//                  SliverPersistentHeader(
//                    pinned: true,
//                    delegate: CustomAppbar(
//                        maxExtent: 130,
//                        topSafeArea: 0
//                        ,
//                    ),
//                  ),

                        SliverAppBar(
                          pinned: false,
                          collapsedHeight: 200,
                          toolbarHeight: 50,
                          leading: IconButton(
                            icon: Icon(Icons.menu),
                            onPressed: () {
                              Scrolls.innerDrawerKey.currentState!
                                  .open(direction: InnerDrawerDirection.end);
                            },
                          ),
                          actions: [
                            IconButton(
                              icon: Icon(Icons.phone),
                              onPressed: () {},
                            )
                          ],
                          centerTitle: true,
                          title: RaisedButton.icon(
                            onPressed: () {},
                            icon: Icon(Icons.keyboard_arrow_down),
                            label: Text("تهران"),
                            color: Colors.transparent,
                            elevation: 0,
                            textColor: Colors.white,
                          ),
                          shadowColor: Colors.transparent,
                          backgroundColor: Colors.transparent,
                        ),
                        SliverToBoxAdapter(
                          child: Container(
                            height: ResponsiveApp().mq.size.height * 0.18,
                          ),
                        ),
                        SliverGrid.count(
                          mainAxisSpacing: 16,
                          childAspectRatio: 16 / 9,
                          crossAxisCount: 3,
                          children: [
                            Container(
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 8.0),
                              decoration: BoxDecoration(
                                  color: Colors.red,
                                  borderRadius: BorderRadius.circular(15)),
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: 5,
                                  ),
                                  Expanded(
                                      flex: 3,
                                      child: Image.asset(
                                          "assets/images/catering.png")),
                                  Expanded(
                                      flex: 2,
                                      child: Text(
                                        "پذیرایی",
                                        style: TextStyle(
                                            color: Colors.white, fontSize: 12),
                                      ))
                                ],
                              ),
                            ),
                            Container(
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 8.0),
                              decoration: BoxDecoration(
                                  color: Colors.blue,
                                  borderRadius: BorderRadius.circular(15)),
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: 5,
                                  ),
                                  Expanded(
                                      flex: 3,
                                      child: Image.asset(
                                          "assets/images/stairs.png")),
                                  Expanded(
                                      flex: 2,
                                      child: Text(
                                        "شستشو راه پله",
                                        style: TextStyle(
                                            color: Colors.white, fontSize: 12),
                                      ))
                                ],
                              ),
                            ),
                            Container(
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 8.0),
                              decoration: BoxDecoration(
                                  color: Colors.deepOrangeAccent,
                                  borderRadius: BorderRadius.circular(15)),
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: 5,
                                  ),
                                  Expanded(
                                      flex: 3,
                                      child: Image.asset(
                                          "assets/images/houseCleaning.png")),
                                  Expanded(
                                      flex: 2,
                                      child: Text(
                                        "نظافت خانه",
                                        style: TextStyle(
                                            color: Colors.white, fontSize: 12),
                                      ))
                                ],
                              ),
                            ),
                            Container(
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 8.0),
                              decoration: BoxDecoration(
                                  color: Colors.lightBlueAccent,
                                  borderRadius: BorderRadius.circular(15)),
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: 5,
                                  ),
                                  Expanded(
                                      flex: 3,
                                      child: Image.asset(
                                          "assets/images/freight-item.png")),
                                  Expanded(
                                      flex: 2,
                                      child: Text(
                                        "اسباب کشی",
                                        style: TextStyle(
                                            color: Colors.white, fontSize: 12),
                                      ))
                                ],
                              ),
                            ),
                            Container(
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 8.0),
                              decoration: BoxDecoration(
                                  color: Colors.pinkAccent,
                                  borderRadius: BorderRadius.circular(15)),
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: 5,
                                  ),
                                  Expanded(
                                      flex: 3,
                                      child: Image.asset(
                                          "assets/images/elevator.png")),
                                  Expanded(
                                      flex: 2,
                                      child: Text(
                                        "تعمیرات آسانسور",
                                        style: TextStyle(
                                            color: Colors.white, fontSize: 12),
                                      ))
                                ],
                              ),
                            ),
                            Container(
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 8.0),
                              decoration: BoxDecoration(
                                  color: Colors.purpleAccent,
                                  borderRadius: BorderRadius.circular(15)),
                              child: Column(
                                children: [
                                  SizedBox(
                                    height: 5,
                                  ),
                                  Expanded(
                                      flex: 3,
                                      child: Image.asset(
                                          "assets/images/carpet.png")),
                                  Expanded(
                                      flex: 2,
                                      child: Text(
                                        "قالیشویی",
                                        style: TextStyle(
                                            color: Colors.white, fontSize: 12),
                                      ))
                                ],
                              ),
                            ),
                          ],
                        ),
                        if (products.listProducts.any((elements) =>
                            elements.category.contains("نظافت منزل")))
                          SliverToBoxAdapter(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(
                                      right: 12.0, top: 12),
                                  child: Text(
                                    "نظافت منزل",
                                    style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                                Container(
                                  padding: EdgeInsets.only(top: 15, bottom: 25),
                                  height: ResponsiveApp().mq.size.height * 0.30,
                                  width: ResponsiveApp().mq.size.width,
                                  child: Selector<ProductsProvider,
                                      List<ProductItem>>(
                                    selector: (_, notifier) =>
                                        notifier.listProducts,
                                    builder: (context, value, child) =>
                                        ListView(
                                      scrollDirection: Axis.horizontal,
                                      children: List<Widget>.generate(
                                        products.listProducts.length,
                                        (index) {
                                          final int count =
                                              products.listProducts.length;
                                          final Animation<double> animation =
                                              Tween<double>(
                                                      begin: 0.0, end: 1.0)
                                                  .animate(
                                            CurvedAnimation(
                                              parent: animationController,
                                              curve: Interval(
                                                  (1 / count) * index, 1.0,
                                                  curve: Curves.fastOutSlowIn),
                                            ),
                                          );
                                          return Padding(
                                            padding: const EdgeInsets.only(
                                                right: 16, left: 16, bottom: 8),
                                            child: ListShow(
                                                products.listProducts[index],
                                                animationController,
                                                animation),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        SliverToBoxAdapter(
                          child: Container(
                            height: 200,
                          ),
                        ),
                        if (products.listProducts.any((element) =>
                            element.category.contains("پیشنهاد ویژه")))
                          SliverToBoxAdapter(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(
                                      right: 12.0, top: 12, bottom: 16),
                                  child: Text(
                                    "پیشنهاد ویژه",
                                    style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                                Container(
                                  color: Colors.transparent,
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 16.0),
                                  child: Container(
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(25))),
                                    height:
                                        ResponsiveApp().mq.size.height * 0.25,
                                    width: ResponsiveApp().mq.size.width,
                                    child: ClipRRect(
                                      borderRadius:
                                          BorderRadius.all(Radius.circular(25)),
                                      child: Image.network(
                                        products.listProducts
                                            .firstWhere((element) => element
                                                .category
                                                .contains("پیشنهاد ویژه"))
                                            .image,
                                        width: ResponsiveApp().mq.size.width,
                                        alignment: Alignment.centerLeft,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                    ChangeNotifierProvider(
                        create: (_) => PageOffsetAndDrawerNotifier(),
                        child: CategoryFirstWidget()),
                  ],
                );
        }
      }),
    );
  }
}

class ListShow extends StatelessWidget {
  ListShow(
    this.product,
    this.animationController,
    this.animation,
  );

  final ProductItem product;
  final AnimationController animationController;
  final Animation<double> animation;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => AutoRouter.of(context).push(ProductRouter(product: product)),
      child: AnimatedBuilder(
        animation: animationController,
        builder: (context, child) {
          return FadeTransition(
            opacity: animation,
            child: Transform(
              transform: Matrix4.translationValues(
                  0.0, 50 * (1 - animation.value), 0.0),
              child: FittedBox(
                child: Container(
                  width: ResponsiveApp().mq.size.width * 0.5,
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: const BorderRadius.all(Radius.circular(16.0)),
                    boxShadow: <BoxShadow>[
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.6),
                        offset: const Offset(-2, 4),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: const BorderRadius.all(Radius.circular(16.0)),
                    child: Stack(
                      children: <Widget>[
                        Column(
                          children: <Widget>[
                            Expanded(
                              flex: 2,
                              child: Hero(
                                tag: product.title,
                                child: Image.network(
                                  product.image,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => Center(
                                      child: Icon(
                                    FontAwesomeIcons.images,
                                    color: Colors.red.shade900,
                                  )),
                                ),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                color: Colors.white,
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: <Widget>[
                                    Expanded(
                                      child: Container(
                                        child: Padding(
                                          padding: const EdgeInsets.only(
                                              right: 8, top: 8, bottom: 8),
                                          child: FittedBox(
                                            alignment: Alignment.centerRight,
                                            child: Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: <Widget>[
                                                Text(
                                                  product.title,
                                                  textAlign: TextAlign.left,
                                                  style: TextStyle(
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      fontSize: 20),
                                                ),
                                                Row(
                                                  crossAxisAlignment:
                                                      CrossAxisAlignment.center,
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.start,
                                                  children: <Widget>[
                                                    Text(
                                                      product.index.toString(),
                                                      style: TextStyle(
                                                          fontSize: 14,
                                                          color: Colors.grey
                                                              .withOpacity(
                                                                  0.8)),
                                                    ),
                                                    const SizedBox(
                                                      width: 4,
                                                    ),
                                                    Icon(
                                                        FontAwesomeIcons
                                                            .mapMarkerAlt,
                                                        size: 12,
                                                        color: Colors.blue),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        Positioned(
                          top: 8,
                          right: 8,
                          child: Material(
                            color: Colors.transparent,
                            child: InkWell(
                              borderRadius: const BorderRadius.all(
                                Radius.circular(32.0),
                              ),
                              onTap: () {},
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Icon(
                                  Icons.favorite_border,
                                  color: Colors.deepPurple,
                                ),
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
