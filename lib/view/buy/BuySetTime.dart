import 'dart:ui';
import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';

import 'package:poopak_app/model/Products.dart';
import 'package:poopak_app/helpers/const.dart';
import '../../view/main.dart';
import 'design/multi_select_item.dart';
import 'package:poopak_app/view/buy/ordering_page.dart';
import 'design/single_select_item.dart';
import 'buy_page_appbar.dart';
import 'buy_vmodel.dart';
import 'package:provider/provider.dart';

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
    var valuable = Provider.of<BuyVModel>(context, listen: false);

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
        Consumer<BuyVModel>(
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
                          ? Theme.of(context).colorScheme.secondary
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
                                    ? Theme.of(context).colorScheme.secondary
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
                                  color: Theme.of(context).colorScheme.secondary,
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
                      builder: (_) => Container(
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
                            bottomNavigationBar: CustomRaisedButton(
                              onPress: () => Navigator.pop(context),
                                color: Theme.of(context).colorScheme.secondary,
                                textColor: Colors.white,
                                text: "تایید"),
                            body: ChangeNotifierProvider.value(
                              value: valuable,
                              child: Padding(
                                padding: const EdgeInsets.only(top: 16),
                                child: isSingle
                                    ? SingleSelectItem(temp, i)
                                    : MultiSelectItem(temp, i),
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
    var valuable = Provider.of<BuyVModel>(context, listen: false);
    valuable.session["title"]=widget.product.title;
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
            valuable.validator=[];
            valuable.pageCounter--;
            orderKey.currentState!.canPop()
                ? orderKey.currentState!.pop()
                : Navigator.of(context).pop();
            return Future.value(false);
          },
          child: Container(
            height: ResponsiveApp().mq.size.height,
            width: ResponsiveApp().mq.size.width,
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
                        builder: (_) => OrderingPage(
                             orderKey, widget.product, multiWidgets),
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
