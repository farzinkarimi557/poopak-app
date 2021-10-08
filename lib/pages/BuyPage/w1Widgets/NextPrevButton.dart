import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:page_transition/page_transition.dart';
import 'package:poopak_app/classes/user.dart';
import 'package:poopak_app/helpers/const.dart';
import 'package:poopak_app/main.dart';
import 'package:poopak_app/models/CustomShowDialog.dart';
import 'package:poopak_app/models/Scaffolds.dart';
import 'package:poopak_app/pages/BuyPage/LocationWidget.dart';
import 'package:poopak_app/pages/BuyPage/w1Widgets/LocationAndTime.dart';
import 'package:poopak_app/pages/BuyPage/w1Widgets/PaymentTab.dart';
import 'package:poopak_app/providers/CityProvider.dart';
import 'package:poopak_app/providers/PaymentTabProvider.dart';
import 'package:poopak_app/providers/addressProvider.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:poopak_app/services/AuthProvider.dart';
import 'package:provider/provider.dart';

class NextPrevWidget extends StatelessWidget {
  NextPrevWidget({required this.materialKey});

  final GlobalKey<NavigatorState> materialKey;

  @override
  Widget build(BuildContext context) {
    var valuable = Provider.of<BuyValuableNotifier>(context, listen: false);
    var user = Provider.of<UserServices>(context, listen: false);
    return Container(
      color: Theme.of(context).backgroundColor,
      alignment: Alignment.bottomCenter,
      height: 64,
      width: ResponsiveApp().mq.size.width,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: nextPrevButton(
            text: 'ثبت و ادامه',
            onPress: () async {
              if (valuable.validator.isNotEmpty) {
                Fluttertoast.showToast(msg: "تمامی بخش ها باید وارد شوند");
                return;
              }
              if (user.user == null) {
                Fluttertoast.showToast(msg: "ابتدا وارد شوید");
                await customAlartDialog(
                    context, ScaffoldKeys.homePageScaffoldKey);

                return;
              }

              switch (valuable.pageCounter) {
                case 0:
                  Navigator.push(
                    materialKey.currentContext!,
                    PageTransition(
                      settings: RouteSettings(arguments: materialKey),
                      type: PageTransitionType.fade,
                      child: MultiProvider(providers: [
                        ChangeNotifierProvider(create: (_) => CityProvider()),
                        ChangeNotifierProvider(
                          create: (_) => AddressProvider(),
                        ),
                      ], child: LocationAndTime(user.user!.name)),
                    ),
                  );
                  break;
                case 1:
                  Navigator.push(
                    materialKey.currentContext!,
                    PageTransition(
                      settings: RouteSettings(arguments: materialKey),
                      type: PageTransitionType.fade,
                      child: MultiProvider(providers: [
                        ChangeNotifierProvider(
                          create: (context) => PaymentTabProvider(),
                        )
                      ], child: PaymentTab()),
                    ),
                  );
                  break;
                case 2:
                  Navigator.push(
                    materialKey.currentContext!,
                    PageTransition(
                      settings: RouteSettings(arguments: materialKey),
                      type: PageTransitionType.fade,
                      child: MultiProvider(
                          providers: [
                            ChangeNotifierProvider(
                                create: (_) => CityProvider()),
                            ChangeNotifierProvider(
                              create: (_) => AddressProvider(),
                            ),
                          ],
                          child: Container(
                            color: Colors.blue,
                          )),
                    ),
                  );
                  break;
              }
              valuable.pageCounter++;
            },
            textColor: Colors.white,
            color: Theme.of(context).accentColor),
      ),
    );
  }
}
