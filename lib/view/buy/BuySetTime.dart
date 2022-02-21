import 'dart:ui';
import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import 'package:poopak_app/model/Products.dart';
import 'package:poopak_app/helpers/const.dart';
import 'package:poopak_app/view/map_location/address_vmodel.dart';
import 'design/multi_select_item.dart';
import 'package:poopak_app/view/buy/ordering_page.dart';
import 'design/single_select_item.dart';
import 'buy_page_appbar.dart';
import 'buy_vmodel.dart';
import 'package:provider/provider.dart';

class BuyPage extends StatelessWidget {
  BuyPage(this.product);
  ProductItem product;
  GlobalKey<NavigatorState> orderKey = GlobalKey<NavigatorState>();


  @override
  Widget build(BuildContext context) {
    var valuable = Provider.of<BuyVModel>(context, listen: false);
    valuable.session["title"] = product.title;
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Theme.of(context).backgroundColor,
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          shadowColor: Colors.transparent,
          backgroundColor: Colors.transparent,
          centerTitle: true,
          title: Container(
            alignment: Alignment.center,
            child: Text(
              'ثبت سرویس',
              style:
                  TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
            ),
          ),
          actions: [
            IconButton(
              icon: Icon(
                Icons.add,
                color: Colors.transparent,
              ),
              onPressed: null,
            )
          ],
          leading: IconButton(
              icon: Icon(
                EvaIcons.arrowForward,
                color: Colors.black,
              ),
              onPressed: () => Navigator.of(context).pop()),
        ),
        body: WillPopScope(
          onWillPop: () {
            valuable.validator = [];
            valuable.pageCounter--;
            orderKey.currentState!.canPop()
                ? orderKey.currentState!.pop()
                : Navigator.of(context).pop();
            return Future.value(false);
          },
          child: Column(
            children: [
              Expanded(flex: 1, child: GestureDetector(
                  onTap: () => print(valuable.validator),
                  child: BuyPageAppbar())),
              Expanded(
                  flex: 6,
                  child: Navigator(
                    key: orderKey,
                    onGenerateRoute: (settings) => MaterialPageRoute(
                      builder: (_) => ChangeNotifierProvider.value(
                        value:
                            Provider.of<AddressVModel>(context, listen: false),
                        child: OrderingPage(
                            orderKey, product),
                      ),
                    ),
                  )),
            ],
          ),
        ),
      ),
    );
  }
}

int findInitial(ProductItem product) {
  var type = product.option.where((element) => element['type'] == 1);

  return type.length;
}
