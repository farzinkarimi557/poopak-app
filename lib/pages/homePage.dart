import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_swiper/flutter_swiper.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:poopak_app/models/Design/FirstPageDesign.dart';
import 'package:poopak_app/models/ScrollControllers.dart';
import 'package:poopak_app/models/appbar.dart';
import 'package:http/http.dart' as http;
import 'package:poopak_app/services/FakeAuth.dart';
import 'package:poopak_app/services/FakeUser.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin{
  AnimationController animationController;

  Future firstPageFuture;

  _getProducts() async {
    await Future.delayed(Duration(seconds: 2));
    return 'http://www.ausmotive.com/images2011/McLaren-MP4-12C-Feb2011-21.jpg';
  }

  @override
  void initState() {
    super.initState();
    firstPageFuture = _getProducts();

    animationController = AnimationController(
        duration: const Duration(milliseconds: 2000), vsync: this);



  }

  @override
  void dispose() {
    super.dispose();
    animationController.dispose();
  }

  @override
  Widget build(BuildContext context) {

    double height = MediaQuery.of(context).size.height;
    print('home page build called');
    return Container(
      color: Colors.white,
      child: FutureBuilder(
        future: firstPageFuture,
        builder: (context, snapshot) {
          switch (snapshot.connectionState) {
            case ConnectionState.none:
              return Center(
                child: Text('خطا در اتصال'),
              );
            case ConnectionState.active:
            case ConnectionState.waiting:
              return Center(
                child: CircularProgressIndicator(),
              );
            default:
              return Stack(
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
                            child: Directionality(
                              textDirection: TextDirection.rtl,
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
                          ),
                        )),

                        SliverToBoxAdapter(
                          child: Directionality(
                            textDirection: TextDirection.rtl,
                            child: Container(
                              padding: EdgeInsets.symmetric(vertical: 30),
                              height: height * 0.5,
                              width: MediaQuery.of(context).size.width,
                              child:


                                  ListView(
                                    scrollDirection: Axis.horizontal,
                                    children: List<Widget>.generate(listshow.length, (index) {
                                      final int count = listshow.length;
                                      final Animation<double> animation =
                                      Tween<double>(begin: 0.0, end: 1.0).animate(
                                        CurvedAnimation(
                                          parent: animationController,
                                          curve: Interval((1 / count) * index, 1.0,
                                              curve: Curves.fastOutSlowIn),
                                        ),
                                      );
                                      animationController.forward();
                                      return Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 16),
                                        child: ListShow(
                                            listshow[index], animationController, animation),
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
              );
          }
        },
      ),
    );
  }
}

class ListShow extends StatelessWidget {
  ListShow(
    this.listShow,
    this.animationController,
    this.animation,
  );

  final String listShow;
  final AnimationController animationController;
  final Animation<dynamic> animation;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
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
                      color: Colors.red,
                      borderRadius:
                          const BorderRadius.all(Radius.circular(16.0)),
                      // border: new Border.all(
                      //     color: DesignCourseAppTheme.notWhite),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        listShow,
                        textAlign: TextAlign.left,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 16,
                          letterSpacing: 0.27,
                          color: Colors.grey,
                        ),
                      ),
                    ))
              ],
            ),
          ),
        );
      },
    );
  }
}

List<String> listshow = [
  'farzin',
  'mohammad ',
  'farzad',
  'shyan ',
  'hiwa',
  'x',
  'y',
  'kawyan',
  'momal',
  'monib',
];
