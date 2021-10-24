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

import 'package:poopak_app/main.dart';
import 'package:poopak_app/pages/BuyPage/LocationWidget.dart';
import 'package:poopak_app/pages/BuyPage/MultiSelectWidget.dart';
import 'package:poopak_app/pages/BuyPage/singleWidget.dart';
import 'package:poopak_app/pages/BuyPage/w1Widgets/CustomerWidget.dart';
import 'package:poopak_app/pages/BuyPage/w1Widgets/DateAndTimeWidget.dart';
import 'package:poopak_app/pages/BuyPage/w1Widgets/DutyWidget.dart';
import 'package:poopak_app/pages/BuyPage/w1Widgets/GenderWidget.dart';
import 'package:poopak_app/pages/BuyPage/w1Widgets/IsEmptyWidget.dart';
import 'package:poopak_app/pages/BuyPage/w1Widgets/NextPrevButton.dart';
import 'package:poopak_app/pages/BuyPage/w1Widgets/TypeTimeWidget.dart';
import 'package:poopak_app/pages/BuyPage/w1Widgets/bedrooms.dart';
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
  _BuyPageState createState() => _BuyPageState();
}

class _BuyPageState extends State<BuyPage> with SingleTickerProviderStateMixin {
  GlobalKey<NavigatorState> materialKey = GlobalKey<NavigatorState>();
  late List<dynamic> singleSelect;
  late List<dynamic> multiSelect;
  late int initialPage;
  ScrollController scrollController = ScrollController();

  @override
  void initState() {
    initialPage = findInitial(widget.product);
    super.initState();
  }

  List<Widget> multiWidgets(bool isSingle, int keyIndex) {
    var valuable = Provider.of<BuyValuableNotifier>(context, listen: false);

    // <<<<< Note this change for the return type
    List<Widget> listings = [];
    var temp = isSingle ? singleSelect : multiSelect;

    for (int i = 0; i < temp.length; i++) {
      valuable.validator.add("listTile");

      if (isSingle
          ? valuable.singleWidget[temp[i]['title']] == null
          : valuable.multiSelectWidget[temp[i]['title']] == null)
        isSingle
            ? valuable.singleWidget[temp[i]['title']] = ''
            : valuable.multiSelectWidget[temp[i]['title']] = [];

      listings.add(
        Consumer<BuyValuableNotifier>(
          builder: (_, __, ___) {
            int bufferSize = isSingle
                ? valuable.singleWidget[temp[i]['title']]!.length
                : valuable.multiSelectWidget[temp[i]['title']]!.length;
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
                        child: Text(
                          "${i + keyIndex + 1} ${temp[i]["title"].toString()}",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: bufferSize > 0
                                  ? Theme.of(context).accentColor
                                  : Colors.grey),
                        )),
                  ),
                  leading: bufferSize > 0
                      ? Icon(
                          Icons.check_box,
                          color: Theme.of(context).accentColor,
                        )
                      : Icon(
                          Icons.check_box_outline_blank,
                          color: Colors.grey,
                        ),
                  onTap: () {
                    showCupertinoModalBottomSheet(
                      expand: false,
                      context: context,
                      builder: (context) => Container(
                        height: ResponsiveApp().mq.size.height * 0.5,
                        child: Directionality(
                          textDirection: TextDirection.rtl,
                          child: Scaffold(
                            appBar: AppBar(
                              title: Text(
                                temp[i]["title"].toString(),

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
                            body: SingleChildScrollView(
                              child: ChangeNotifierProvider.value(
                                value: valuable,
                                child: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 16),
                                  child: isSingle
                                      ? SingleWidget(temp, i)
                                      : MultiSelectWidget(temp, i),
                                ),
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
  void didChangeDependencies() {
    singleSelect =
        widget.product.option.where((element) => element["type"] == 2).toList();
    multiSelect =
        widget.product.option.where((element) => element["type"] == 3).toList();

    super.didChangeDependencies();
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
              materialKey.currentState!.canPop()
                  ? materialKey.currentState!.pop()
                  : Navigator.of(context).pop();
              return Future.value(false);
            },
            child: Column(
              children: [
                Expanded(
                  flex: 1,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: FittedBox(
                      child: Container(
                        width: ResponsiveApp().mq.size.width,
                        child: Selector<BuyValuableNotifier, int>(
                          selector: (_, v) => v.pageCounter,
                          builder: (_, value, __) => Column(
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 20),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Column(
                                          children: [
                                            Icon(
                                              Icons.adjust,
                                              color: value == 0
                                                  ? Theme.of(context)
                                                      .accentColor
                                                  : Colors.grey,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                        child: DottedLine(
                                      dashGapLength: 5,
                                      dashLength: 5,
                                    )),
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Column(
                                          children: [
                                            Icon(
                                              Icons.adjust,
                                              color: value == 1
                                                  ? Theme.of(context)
                                                      .accentColor
                                                  : Colors.grey,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                        child: DottedLine(
                                      dashGapLength: 5,
                                      dashLength: 5,
                                    )),
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Column(
                                          children: [
                                            Icon(
                                              Icons.adjust,
                                              color: value == 2
                                                  ? Theme.of(context)
                                                      .accentColor
                                                  : Colors.grey,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                        child: DottedLine(
                                      dashGapLength: 5,
                                      dashLength: 5,
                                    )),
                                    Expanded(
                                      child: Container(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Column(
                                          children: [
                                            Icon(
                                              Icons.adjust,
                                              color: value == 3
                                                  ? Theme.of(context)
                                                      .accentColor
                                                  : Colors.grey,
                                            ),
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  FittedBox(
                                      child: Text(
                                    "جزئیات سرویس",
                                    style: TextStyle(
                                        color: value == 0
                                            ? Theme.of(context).accentColor
                                            : Colors.grey),
                                  )),
                                  FittedBox(
                                    child: Text(
                                      "ثبت آدرس",
                                      style: TextStyle(
                                          color: value == 1
                                              ? Theme.of(context).accentColor
                                              : Colors.grey),
                                    ),
                                  ),
                                  FittedBox(
                                      child: Text(
                                    "پرداخت سفارش",
                                    style: TextStyle(
                                        color: value == 2
                                            ? Theme.of(context).accentColor
                                            : Colors.grey),
                                  )),
                                  FittedBox(
                                      child: Text(
                                    " بخش نهایی   ",
                                    style: TextStyle(
                                        color: value == 3
                                            ? Theme.of(context).accentColor
                                            : Colors.grey),
                                  ))
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 16,
                ),
                Divider(
                  height: 0,
                  color: Theme.of(context).accentColor,
                ),
                Expanded(
                  flex: 6,
                  child: MaterialApp(
                    locale: Localizations.localeOf(context),
                    navigatorKey: materialKey,
                    theme: Theme.of(context),
                    home: Scaffold(
                      bottomNavigationBar: NextPrevWidget(
                        materialKey: materialKey,
                      ),
                      backgroundColor: Theme.of(context).backgroundColor,
                      resizeToAvoidBottomInset: false,
                      body: Directionality(
                        textDirection: TextDirection.rtl,
                        child: Container(
                          margin: EdgeInsets.only(right: 16),
                          child: ListView.custom(
                            physics: BouncingScrollPhysics(),
                            controller: scrollController,
                            childrenDelegate: SliverChildListDelegate(
                              [
                                ListView(
                                  physics: NeverScrollableScrollPhysics(),
                                  padding: const EdgeInsets.all(20)
                                      .copyWith(top: 10, right: 8),
                                  shrinkWrap: true,
                                  children: [
                                    ...multiWidgets(false, 0),
                                    ...multiWidgets(true, multiSelect.length),
                                  ],
                                ),
                                if (widget.product.option.any((element) =>
                                    element.containsKey("genderWidget")))
                                  ...GenderWidget(context),
                                if (widget.product.option.any((element) =>
                                    element.containsKey("dutyWidget")))
                                  ...workerNumber(context),
                                if (widget.product.option.any((element) =>
                                    element
                                        .containsKey("genderWidgetCustomer")))
                                  ...GenderWidgetCustomer(context),
                                if (widget.product.option.any((element) =>
                                    element.containsKey("typeTimeWidget")))
                                  ...typeTimeWidget(context),
                                if (widget.product.option.any((element) =>
                                    element.containsKey("isEmptyRoomWidget")))
                                  ...IsEmptyRoomWidget(context),
                                if (widget.product.option.any((element) =>
                                    element.containsKey("countOfFloors")))
                                  ...countOfFloors(context),
                                if (widget.product.option.any((element) =>
                                    element.containsKey("dutyWidget")))
                                  ...bedroomsAndBathrooms(context),
                                if (widget.product.option.any((element) =>
                                    element.containsKey("extraWork")))
                                  ...extraJobs(
                                      context,
                                      widget.product.option.firstWhere(
                                          (element) => element['type'] == 4)),
                                SizedBox(
                                  height: 200,
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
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
