import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:poopak_app/classes/address.dart';
import 'package:poopak_app/main.dart';
import 'package:poopak_app/pages/BuyPage/LocationWidget.dart';
import 'package:poopak_app/pages/BuyPage/w1Widgets/DateAndTimeWidget.dart';
import 'package:poopak_app/pages/BuyPage/w1Widgets/NextPrevButton.dart';
import 'package:poopak_app/pages/BuyPage/w1Widgets/TimeWidget.dart';
import 'package:poopak_app/providers/CityProvider.dart';
import 'package:poopak_app/providers/addressProvider.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:provider/provider.dart';

class LocationAndTime extends StatelessWidget {
  LocationAndTime(this.userName);

  final String userName;

  @override
  Widget build(BuildContext context) {
    final GlobalKey<NavigatorState> args =
        ModalRoute.of(context)!.settings.arguments as GlobalKey<NavigatorState>;
    var userAddress = Provider.of<AddressProvider>(context, listen: false);
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        bottomNavigationBar: NextPrevWidget(
          materialKey: args,
        ),
        backgroundColor: Theme.of(context).backgroundColor,
        resizeToAvoidBottomInset: false,
        body: FutureBuilder(
          future: userAddress.getUserAdresses(),
          builder: (context, snapshot) => Consumer<AddressProvider>(
            builder: (_, value, ___) =>
                snapshot.connectionState == ConnectionState.waiting
                    ? Center(
                        child: SpinKitWave(
                          color: Theme.of(context).accentColor,
                        ),
                      )
                    : SingleChildScrollView(
                        child: Container(
                          child: Column(
                            children: [
                              SizedBox(
                                height: 20,
                              ),
                              Divider(
                                color: Colors.grey,
                              ),
                              Selector<BuyValuableNotifier, String?>(
                                selector: (_, v) => v.location,
                                builder: (_, value, __) {
                                  return ListTile(
                                    onTap: () {
                                      showCupertinoModalBottomSheet(
                                        topRadius: Radius.circular(15),
                                        barrierColor: Colors.black12,
                                        expand: false,
                                        context: context,
                                        builder: (context) =>
                                            MultiProvider(providers: [
                                          ChangeNotifierProvider(
                                              create: (_) => CityProvider()),
                                          ChangeNotifierProvider(
                                            create: (_) => AddressProvider(),
                                          ),
                                        ], child: LocationWidget(userName)),
                                      );
                                    },
                                    title: Wrap(
                                      spacing: 12,
                                      children: [
                                        Icon(
                                          Icons.location_on,
                                          color: Colors.black54,
                                        ),
                                        if (value == null || value.isEmpty)
                                          Text("انتخاب آدرس")
                                        else
                                          Text(userAddress
                                              .address[int.parse(value)]
                                              .provinceCity),
                                      ],
                                    ),
                                    trailing: Icon(Icons.keyboard_arrow_down),
                                    subtitle: value == null || value.isEmpty
                                        ? Text("آدرس مورد نظر را انتخاب کنید")
                                        : Text(userAddress
                                            .address[int.parse(value)]
                                            .addressEntered),
                                  );
                                },
                              ),
                              Divider(
                                color: Colors.grey,
                              ),
                              DateAndTimeWidget(),
                            ],
                          ),
                        ),
                      ),
          ),
        ),
      ),
    );
  }
}
