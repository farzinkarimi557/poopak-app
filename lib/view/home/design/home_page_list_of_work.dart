import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:poopak_app/model/Products.dart';
import '../../../view_model/product_vmodel.dart';
import 'package:poopak_app/routes/setting_route.gr.dart';
import 'package:poopak_app/view/main.dart';
import 'package:provider/provider.dart';

class HomePageListOfWork extends StatelessWidget {
  HomePageListOfWork(this.product, this.controller);

  final List<ProductItem> product;
  final AnimationController controller;

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 12.0, top: 12),
            child: Text(
              "نظافت منزل",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
          Container(
            padding: EdgeInsets.only(top: 15, bottom: 25),
            height: ResponsiveApp().mq.size.height * 0.35,
            width: ResponsiveApp().mq.size.width,
            child: Selector<ProductsVModel, List<ProductItem>>(
              selector: (_, notifier) => notifier.products,
              builder: (context, value, child) => ListView(
                scrollDirection: Axis.horizontal,
                children: List<Widget>.generate(
                  product.length,
                  (index) {
                    final int count = product.length;
                    final Animation<double> animation =
                        Tween<double>(begin: 0.0, end: 1.0).animate(
                      CurvedAnimation(
                        parent: controller,
                        curve: Interval((1 / count) * index, 1.0,
                            curve: Curves.fastOutSlowIn),
                      ),
                    );
                    return Container(
                      decoration: BoxDecoration(boxShadow: [
                        BoxShadow(
                            spreadRadius: 0,
                            blurRadius: 30,
                            color: Theme.of(context)
                                .colorScheme
                                .secondary
                                .withOpacity(0.1),
                            offset: Offset(0, 20))
                      ]),
                      padding:
                          const EdgeInsets.only(right: 16, left: 16, bottom: 8),
                      child: ListShow(product[index], controller, animation),
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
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
                  width: ResponsiveApp().mq.size.width * 0.6,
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
                                  width: double.maxFinite,
                                  fit: BoxFit.fill,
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
                                alignment: Alignment.topRight,
                                padding:
                                    const EdgeInsets.only(bottom: 8, right: 16),
                                child: FittedBox(
                                  alignment: Alignment.topRight,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: <Widget>[
                                      Text(
                                        product.title,
                                        style: TextStyle(
                                            fontWeight: FontWeight.w600,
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
                                                    .withOpacity(0.8)),
                                          ),
                                          const SizedBox(
                                            width: 4,
                                          ),
                                          Icon(FontAwesomeIcons.mapMarkerAlt,
                                              size: 12,
                                              color: Theme.of(context)
                                                  .colorScheme
                                                  .secondary),
                                        ],
                                      ),
                                    ],
                                  ),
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
                                  color: Colors.black,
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
