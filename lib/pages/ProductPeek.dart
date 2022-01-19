import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:poopak_app/classes/Products.dart';
import '../view/main.dart';
import 'package:poopak_app/pages/BuyPage/BuySetTime.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:poopak_app/routes/setting_route.gr.dart';
import 'package:poopak_app/services/AuthProvider.dart';
import 'package:provider/provider.dart';

class ProductPeek extends StatelessWidget {
  ProductPeek(this.product);

  final ProductItem product;

  @override
  Widget build(BuildContext context) {
    var user = Provider.of<UserServices>(context, listen: false);
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Theme.of(context).backgroundColor,
        resizeToAvoidBottomInset: false,
        body: Stack(
          children: [
            CustomScrollView(
              slivers: <Widget>[
                SliverAppBar(
                  expandedHeight: 200,
                  pinned: true,
                  flexibleSpace: FlexibleSpaceBar(
                    background: Container(
                      color: Theme.of(context).accentColor,
                      child: Hero(
                        tag: product.title,
                        child: FadeInImage.assetNetwork(
                          placeholder: 'assets/images/grey.jpg',
                          fit: BoxFit.cover,
                          placeholderCacheHeight: 230,
                          imageErrorBuilder: (_, __, ___) => Center(
                            child: Icon(FontAwesomeIcons.images),
                          ),
                          fadeInCurve: Curves.easeOutSine,
                          placeholderCacheWidth:
                              (ResponsiveApp().mq.size.width).toInt(),
                          image: product.image,
                          fadeInDuration: Duration(milliseconds: 100),
                        ),
                      ),
                    ),
                  ),
                ),
                SliverList(
                    delegate: SliverChildListDelegate([
                  SizedBox(
                    height: 10,
                  ),
                  Container(
                    child: product.title != null
                        ? Text(
                            product.title,
                            style:
                                TextStyle(fontSize: 25, fontFamily: 'HeadLine'),
                            textAlign: TextAlign.center,
                          )
                        : Text('no titles'),
                  ),
                  SizedBox(
                    height: 20,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Divider(
                        color: Theme.of(context).accentColor,
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 20,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      children: <Widget>[
                        product.fullDetails != null
                            ? Text(
                                product.fullDetails,
                                style: TextStyle(fontSize: 19),
                              )
                            : Text('no description'),
                      ],
                    ),
                  )
                ]))
              ],
            ),
            Container(
                alignment: Alignment.bottomRight,
                width: ResponsiveApp().mq.size.width,
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Container(
                            decoration: BoxDecoration(
                                color: Theme.of(context).accentColor,
                                borderRadius: BorderRadius.circular(10)),
                            child: TextButton(
                              onPressed: () {

                                Navigator.of(context).push(MaterialPageRoute(
                                  builder: (context) =>
                                      MultiProvider(providers: [
                                    ChangeNotifierProvider(
                                      create: (context) =>
                                          BuyValuableNotifier(),
                                    ),
                                    ChangeNotifierProvider.value(
                                      value: user,
                                    )
                                  ], child: BuyPage(product)),
                                ));
                              },
                              child: Text(
                                'ثبت و ادامه',
                                style: TextStyle(color: Colors.white),
                              ),
                            )),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: Container(
                            decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(color: Colors.black),
                                borderRadius: BorderRadius.circular(10)),
                            child: TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: Text(
                                'انصراف',
                                style: TextStyle(color: Colors.black),
                              ),
                            )),
                      ),
                    )
                  ],
                )),
          ],
        ),
      ),
    );
  }
}
