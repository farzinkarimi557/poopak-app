import 'dart:ui';

import 'package:dotted_line/dotted_line.dart';
import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:expansion_tile_card/expansion_tile_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import 'package:poopak_app/classes/Products.dart';
import 'package:poopak_app/helpers/const.dart';

import '../../view/main.dart';
import 'package:poopak_app/pages/BuyPage/LocationWidget.dart';
import 'package:poopak_app/pages/BuyPage/MultiSelectWidget.dart';
import 'package:poopak_app/pages/BuyPage/ordering_page.dart';
import 'package:poopak_app/pages/BuyPage/singleWidget.dart';
import 'package:auto_route/auto_route.dart';
import 'package:poopak_app/pages/BuyPage/w1Widgets/buy_page_appbar.dart';
import 'package:poopak_app/pages/BuyPage/w1Widgets/countOfFloor.dart';
import 'package:poopak_app/pages/BuyPage/w1Widgets/extraJobs.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:poopak_app/services/AuthProvider.dart';
import 'package:provider/provider.dart';
import 'package:shamsi_date/shamsi_date.dart';

class BuyPage extends StatefulWidget {
  BuyPage(this.product);

  ProductItem product;

  @override
  State<BuyPage> createState() => _BuyPageState();
}

class _BuyPageState extends State<BuyPage> {
  GlobalKey<NavigatorState> orderKey = GlobalKey<NavigatorState>();
  late List<dynamic> singleSelect;
  late List<dynamic> multiSelect;
  late int initialPage;

  List<Widget> multiWidgets(bool isSingle) {
    var valuable = Provider.of<BuyValuableNotifier>(context, listen: false);

    // <<<<< Note this change for the return type
    List<Widget> listings = [];
    final temp = isSingle ? singleSelect : multiSelect;
    final int keyIndex = isSingle ? 0 : singleSelect.length;

    for (int i = 0; i < temp.length; i++) {
      if (isSingle
          ? valuable.session["تک گزینه ای"] == null
          : valuable.session["چند گزینه ای"] == null) {
        if (isSingle) {
          valuable.validator.add("تک گزینه ای ${temp[i]["title"]}");
          valuable.session["تک گزینه ای"] = {
            temp[i]["title"]:""
          };
        }
        else {
          valuable.session["چند گزینه ای"] = {
            temp[i]["title"]: [].cast<String>()
          };
          valuable.validator.add("چند گزینه ای ${temp[i]["title"]}");
        }
      }


      listings.add(
        Consumer<BuyValuableNotifier>(
          builder: (_, __, ___) {
            int bufferSize = isSingle
                ? valuable.session["تک گزینه ای"][temp[i]["title"]].length
                : valuable.session["چند گزینه ای"][temp[i]["title"]].length;
            return Card(
              margin: EdgeInsets.all(6),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5)),
              child: Container(
                decoration: BoxDecoration(
                    border: Border(
                  right: BorderSide(
                      color: bufferSize > 0
                          ? Theme.of(context).accentColor
                          : Colors.grey,
                      width: 2),
                )),
                child: ListTile(
                  title: Directionality(
                    textDirection: TextDirection.rtl,
                    child: Container(
                        alignment: Alignment.centerRight,
                        height: 48,
                        child: FittedBox(
                          child: Text(
                            "${temp[i]["title"].toString()}",
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: bufferSize > 0
                                    ? Theme.of(context).accentColor
                                    : Colors.grey),
                          ),
                        )),
                  ),
                  leading: Container(
                    width: 48,
                    child: Row(
                      children: [
                        Expanded(child: Text((i + keyIndex + 1).toString())),
                        Expanded(
                          child: bufferSize > 0
                              ? Icon(
                                  Icons.check_box,
                                  color: Theme.of(context).accentColor,
                                )
                              : Icon(
                                  Icons.check_box_outline_blank,
                                  color: Colors.grey,
                                ),
                        ),
                      ],
                    ),
                  ),
                  onTap: () {
                    showCupertinoModalBottomSheet(
                      enableDrag: false,
                      expand: false,
                      context: context,
                      builder: (context) => Container(
                        height: ResponsiveApp().mq.size.height * 0.5,
                        child: Directionality(
                          textDirection: TextDirection.rtl,
                          child: Scaffold(
                            appBar: AppBar(
                              title: FittedBox(
                                child: Text(
                                  temp[i]["title"].toString(),
                                ),
                              ),
                              elevation: 0,
                              backgroundColor: Colors.transparent,
                              foregroundColor: Colors.black,
                              centerTitle: true,
                            ),
                            bottomNavigationBar: nextPrevButton(
                                onPress: () => Navigator.pop(context),
                                color: Theme.of(context).accentColor,
                                textColor: Colors.white,
                                text: "تایید"),
                            body: ChangeNotifierProvider.value(
                              value: valuable,
                              child: Padding(
                                padding: const EdgeInsets.only(top: 16),
                                child: isSingle
                                    ? SingleWidget(temp, i)
                                    : MultiSelectWidget(temp, i),
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            );
          },
        ),
      );
    }
    return listings;
  }

  @override
  void initState() {
    initialPage = findInitial(widget.product);

    singleSelect =
        widget.product.option.where((element) => element["type"] == 2).toList();
    multiSelect =
        widget.product.option.where((element) => element["type"] == 3).toList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var valuable = Provider.of<BuyValuableNotifier>(context, listen: false);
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
        body: Container(
          height: ResponsiveApp().mq.size.height,
          width: ResponsiveApp().mq.size.width,
          child: WillPopScope(
            onWillPop: () {
              valuable.pageCounter--;
              orderKey.currentState!.canPop()
                  ? orderKey.currentState!.pop()
                  : Navigator.of(context).pop();
              return Future.value(false);
            },
            child: Column(
              children: [
                Expanded(flex: 1, child: BuyPageAppbar()),
                Expanded(
                    flex: 6,
                    child: Navigator(
                      key: orderKey,
                      onGenerateRoute: (settings) => MaterialPageRoute(
                        builder: (context) => OrderingPage(
                            context, orderKey, widget.product, multiWidgets),
                      ),
                    )),
              ],
            ),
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
