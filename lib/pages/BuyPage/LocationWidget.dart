import 'dart:ui';

import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:poopak_app/helpers/ScreenSize.dart';
import 'package:poopak_app/helpers/const.dart';
import 'package:poopak_app/main.dart';
import 'package:poopak_app/pages/BuyPage/w1Widgets/NextPrevButton.dart';
import 'package:poopak_app/pages/MapPages.dart';
import 'package:poopak_app/providers/CityProvider.dart';
import 'package:poopak_app/providers/MapPageProvider.dart';
import 'package:poopak_app/providers/addressProvider.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:poopak_app/services/AuthProvider.dart';
import 'package:provider/provider.dart';

class LocationWidget extends StatelessWidget {
  LocationWidget(this.userName);

  final String userName;
  final ScrollController scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    var valuable = Provider.of<BuyValuableNotifier>(context, listen: false);
    var userAddress = Provider.of<AddressProvider>(context, listen: false);
    var city = Provider.of<CityProvider>(context, listen: false);

    return Container(
      color: Theme.of(context).backgroundColor,
      height: ResponsiveApp().mq.size.height * 0.5,
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          bottomNavigationBar: nextPrevButton(
              color: Theme.of(context).accentColor,
              text: "تائید آدرس",
              textColor: Colors.white,
              onPress: () {
            if (valuable.location!.isEmpty) {
                  Fluttertoast.showToast(
                      msg: "ساعت باید انتخاب شود",
                      textColor: Colors.white,
                      backgroundColor: Colors.red);
                  return;
                } else
                  Navigator.pop(context);
              }),
          backgroundColor: Theme.of(context).backgroundColor,
          resizeToAvoidBottomInset: false,
          body: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Column(
              children: [
                Container(
                  margin: const EdgeInsets.only(top: 8),
                  decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(5)),
                  height: 8,
                  width: 56,
                ),
                Container(
                  width: ResponsiveApp().mq.size.width,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  child: OutlineButton.icon(
                    color: Theme.of(context).accentColor,
                    highlightedBorderColor: Theme.of(context).accentColor,
                    textColor: Colors.black,
                    padding: const EdgeInsets.symmetric(
                        vertical: 12.0, horizontal: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15)),
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (context) => MultiProvider(
                            providers: [
                              ChangeNotifierProvider(
                                create: (context) => MapPageProvider(),
                              ),
                              ChangeNotifierProvider.value(value: userAddress)
                            ],
                            child: MapPage(
                                selectedCityCode: city.selectedCity.data,
                                userName: userName)),
                      );
                    },
                    borderSide:
                        BorderSide(color: Theme.of(context).accentColor),
                    icon: Icon(Icons.add_circle,
                        color: Theme.of(context).accentColor),
                    label: Text(
                      "افزودن ادرس جدید",
                      style: TextStyle(color: Theme.of(context).accentColor),
                    ),
                  ),
                ),
                FutureBuilder(
                  future: userAddress.getUserAdresses(),
                  builder: (context, snapshot) => Consumer<AddressProvider>(
                    builder: (_, value, ___) => snapshot.connectionState ==
                            ConnectionState.waiting
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              SpinKitWave(
                                color: Theme.of(context).accentColor,
                              ),
                              SizedBox(
                                height: 16,
                              ),
                              Text(
                                "در حال دریافت آدرس ها",
                                style: TextStyle(
                                    color: Theme.of(context)
                                        .accentColor
                                        .withOpacity(0.5)),
                              )
                            ],
                          )
                        : value.address.length > 0
                            ? ListView.builder(
                                padding: EdgeInsets.symmetric(horizontal: 8),
                                shrinkWrap: true,
                                physics: NeverScrollableScrollPhysics(),
                                itemBuilder: (context, index) {
                                  return Selector<BuyValuableNotifier, String?>(
                                    selector: (_, changeNotifier) =>
                                        changeNotifier.location,
                                    builder: (_, value, __) {
                                      return Container(
                                        padding:
                                            EdgeInsets.symmetric(vertical: 10),
                                        child: ListTile(
                                          tileColor: value == index.toString()
                                              ? Theme.of(context)
                                                  .accentColor
                                                  .withOpacity(0.3)
                                              : Colors.white70,
                                          trailing: value == index.toString()
                                              ? Icon(
                                                  Icons.check_circle,
                                                  color: Theme.of(context)
                                                      .accentColor,
                                                )
                                              : Icon(Icons.circle_outlined),
                                          onTap: () => valuable.location =
                                              index.toString(),
                                          contentPadding: EdgeInsets.only(
                                              bottom: 12,
                                              right: 12,
                                              left: 12,
                                              top: 8),
                                          shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                              side: BorderSide(
                                                  color: value ==
                                                          index.toString()
                                                      ? Theme.of(context)
                                                          .accentColor
                                                      : Colors.blueGrey.shade200)),
                                          title: FittedBox(
                                            child: Row(
                                              children: [
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          top: 4, left: 8.0),
                                                  child: Icon(Icons.location_on,
                                                      color: value ==
                                                              index.toString()
                                                          ? Theme.of(context)
                                                              .accentColor
                                                          : Colors.black87),
                                                ),
                                                Text(
                                                  userAddress.address[index]
                                                      .addressEntered,
                                                  style: TextStyle(
                                                      color: value ==
                                                              index.toString()
                                                          ? Theme.of(context)
                                                              .accentColor
                                                          : Colors.black87),
                                                )
                                              ],
                                            ),
                                          ),
                                          subtitle: Container(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 16),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(userAddress.address[index]
                                                    .provinceCity),
                                                Text(userAddress
                                                    .address[index].name)
                                              ],
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                },
                                itemCount: userAddress.address.length,
                              )
                            : Container(
                                child: Text("خطا در دریافت آدرس"),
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
