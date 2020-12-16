import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_swiper/flutter_swiper.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:poopak_app/models/Design/FirstPageDesign.dart';
import 'package:poopak_app/models/Products.dart';
import 'package:poopak_app/models/ScrollControllers.dart';
import 'package:poopak_app/models/appbar.dart';
import 'package:http/http.dart' as http;
import 'package:poopak_app/pages/ProductPeek.dart';
import 'package:poopak_app/providers/getFirstPageService.dart';
import 'package:poopak_app/services/FakeAuth.dart';
import 'package:poopak_app/services/FakeUser.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  AnimationController animationController;

  @override
  void initState() {
    super.initState();

    animationController = AnimationController(
        duration: const Duration(milliseconds: 2000), vsync: this);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    var products = Provider.of<FetchProducts>(context, listen: false);
    products.listProducts.isEmpty?
      products.getProducts().then((value) => animationController.forward()):
    animationController.forward();
  }

  @override
  void dispose() {
    animationController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var products = Provider.of<FetchProducts>(context, listen: false);

    double height = MediaQuery.of(context).size.height;
    print('home page build called');
    return Container(
      color: Colors.white,
      child: Consumer<FetchProducts>(
        builder: (context, value, child) {
          if (value.showSpinner) {
            return Center(
              child: CircularProgressIndicator(),
            );
          } else {
            return value.listProducts.isEmpty
                ? Center(
                    child: GestureDetector(
                        onTap: () async{
                          await value.getProducts();
                        },
                        child: Text('خطا')),
                  )
                : child;
          }
        },
        child: Stack(
          children: [
            ChangeNotifierProvider(
              create: (context) => FakeUser(),
              child: CustomScrollView(
                controller: Scrolls.scrollControllerHomePage,
                physics: AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics()),
                slivers: [
                  SliverPersistentHeader(
                    pinned: true,
                    delegate: CustomAppbar(
                        maxExtent: 130,
                        minExtent: 130,
                        innerDrawerKey: Scrolls.innerDrawerKey),
                  ),
                  SliverToBoxAdapter(
                      child: Container(
                    padding: EdgeInsets.all(15),
                    height: height * 0.35,
                    child: Container(
                      child: Swiper(
                        pagination: new SwiperPagination(),
                        autoplay: true,
                        autoplayDelay: 5000,
                        control: null,
                        itemCount: 3,
                        itemBuilder: (context, index) {
                          return Image.asset(
                            'assets/images/FirstPageCleanMan.png',
                            fit: BoxFit.cover,
                          );
                        },
                      ),
                    ),
                  )),
                  SliverToBoxAdapter(
                    child: Container(
                      padding: EdgeInsets.symmetric(vertical: 30),
                      height: height * 0.5,
                      width: MediaQuery.of(context).size.width,
                      child: Selector<FetchProducts,List<Products>>(
                        selector: (_,notifier) => notifier.listProducts,
                        builder:(context, value, child) =>  ListView(
                          scrollDirection: Axis.horizontal,
                          children: List<Widget>.generate(
                              products.listProducts.length, (index) {
                            final int count = products.listProducts.length;
                            final Animation<double> animation =
                                Tween<double>(begin: 0.0, end: 1.0).animate(
                              CurvedAnimation(
                                parent: animationController,
                                curve: Interval((1 / count) * index, 1.0,
                                    curve: Curves.fastOutSlowIn),
                              ),
                            );
                            return Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              child: ListShow(products.listProducts[index],
                                  animationController, animation),
                            );
                          }),
                        ),
                      ),
                    ),
                  )
                ],
              ),
            )
          ],
        ),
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

  final Products product;
  final AnimationController animationController;
  final Animation<dynamic> animation;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (context) => ProductPeek(product),)),
      child: AnimatedBuilder(
        animation: animationController,
        builder: (context, child) {
          return FadeTransition(
            opacity: animation,
            child: Transform(
              transform:
                  Matrix4.translationValues(0.0, 50 * (1 - animation.value), 0.0),
              child: Stack(
                alignment: AlignmentDirectional.center,
                children: <Widget>[
                  Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                            color: Theme.of(context).accentColor, width: 2),
                        borderRadius:
                            const BorderRadius.all(Radius.circular(16.0)),
                        // border: new Border.all(
                        //     color: DesignCourseAppTheme.notWhite),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Text(
                          product.title,
                          textAlign: TextAlign.left,
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 16,
                            letterSpacing: 0.27,
                            color: Colors.black,
                          ),
                        ),
                      ))
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
