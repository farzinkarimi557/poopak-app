import 'package:flutter/material.dart';
import 'package:flutter_swiper_plus/flutter_swiper_plus.dart';
import 'package:poopak_app/main.dart';
import 'package:poopak_app/pages/CategoryList.dart';
import 'package:poopak_app/providers/FirstPageOffsetProvider.dart';
import 'package:poopak_app/helpers/ScreenSize.dart';
import 'package:poopak_app/helpers/pathRender.dart';
import 'package:poopak_app/helpers/searchTextField.dart';
import 'package:poopak_app/providers/ProductService.dart';
import 'package:provider/provider.dart';
import 'package:styled_widget/styled_widget.dart';

class FirstPageBackGround extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xff38308a), Colors.transparent],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
    );
  }
}

class FirstPageImage1 extends StatelessWidget {
  FirstPageImage1();

  @override
  Widget build(BuildContext context) {
    return Consumer<PageOffsetAndDrawerNotifier>(
      builder: (context, notifier, _) {
        return Positioned(
          top: notifier.offset > 0 ? -notifier.offset : 0,
          height: notifier.offset > 0 ? 150 : 150 - notifier.offset * 0.9,
          child: Container(
            decoration: BoxDecoration(
                color: Colors.deepPurple,
                borderRadius: BorderRadius.only(
                    bottomRight: Radius.circular(
                        notifier.offset >= 0 ? 20 : 20 + notifier.offset / 4.5),
                    bottomLeft: Radius.circular(notifier.offset >= 0
                        ? 20
                        : 20 + notifier.offset / 4.5))),
            width: ResponsiveApp().mq.size.width,
            alignment: Alignment.topCenter,
            child: Container(
              alignment: Alignment.bottomLeft,
              padding: EdgeInsets.only(right: 60, left: 20),
            ),
          ),
        );
      },
    );
  }
}

class CategoryFirstWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var products = Provider.of<ProductsProvider>(context, listen: false);

    return Consumer<PageOffsetAndDrawerNotifier>(
        builder: (context, notifier, child) => AnimatedPositioned(
              duration: Duration(milliseconds: 25),
              top: ResponsiveApp().mq.size.height * 0.12 - notifier.offset,
              height: ResponsiveApp().mq.size.height * 0.32,
              child: Container(
                width: ResponsiveApp().mq.size.width,
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Card(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15)),
                  elevation: 2,
                  child: Swiper(
                      itemBuilder: (context, index) => GridView.count(
                            physics: NeverScrollableScrollPhysics(),
                            crossAxisCount: 4,
                            children: List.generate(
                              products.categoryItem.length,
                              (index) => ListTile(
                                onTap: () {
                                  Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) =>
                                        ChangeNotifierProvider.value(
                                            value: products,
                                            child: CategoryList(
                                                products.categoryItem[index])),
                                  ));
                                },
                                subtitle: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    products.categoryItem[index].title,
                                    style: TextStyle(fontSize: 10),
                                  ),
                                ),
                                title: Card(
                                  child: Padding(
                                    padding: const EdgeInsets.all(4.0),
                                    child: Image.asset(
                                        products.categoryItem[index].image),
                                  ),
                                ),
                              ),
                            ),
                          ),
                      loop: false,
                      pagination:
                          SwiperPagination(margin: const EdgeInsets.all(5)),
                      itemCount: 1),
                ),
              ),
            ));
  }
}
