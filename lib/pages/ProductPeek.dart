import 'package:flutter/material.dart';
import 'package:poopak_app/models/Products.dart';
import 'package:poopak_app/pages/BuyPage/BuySetTime.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:provider/provider.dart';

class ProductPeek extends StatelessWidget {
  ProductPeek(this.product);

  final Products product;

  @override
  Widget build(BuildContext context) {
    double height = MediaQuery.of(context).size.height;
    double width = MediaQuery.of(context).size.width;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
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
                      child: FadeInImage.assetNetwork(
                        placeholder: 'assets/images/grey.jpg',
                        fit: BoxFit.cover,
                        placeholderCacheHeight: 230,
                        fadeInCurve: Curves.easeOutSine,
                        placeholderCacheWidth:
                            (MediaQuery.of(context).size.width).toInt(),
                        image: product.image,
                        fadeInDuration: Duration(milliseconds: 100),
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
                width: width,
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                            decoration: BoxDecoration(
                                color: Theme.of(context).accentColor,
                                borderRadius: BorderRadius.circular(10)),
                            child: TextButton(
                              onPressed: () {
                                Navigator.of(context).push(MaterialPageRoute(
                                  builder: (context) => ChangeNotifierProvider(
                                     create: (context) => BuyValuableNotifier(),

                                      child: BuyPage(product)),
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
                        padding: const EdgeInsets.all(8.0),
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
