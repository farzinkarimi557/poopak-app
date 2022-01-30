import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:page_transition/page_transition.dart';
import 'package:poopak_app/helpers/CustomShowDialog.dart';
import 'package:poopak_app/helpers/const.dart';
import 'package:poopak_app/model/Products.dart';
import '../../view_model/city_vmodel.dart';
import 'package:poopak_app/view_model/user_vmodel.dart';
import '../auth/auth_vmodel.dart';
import 'package:poopak_app/view/buy/LocationAndTime.dart';
import 'package:poopak_app/view/buy/buy_vmodel.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:poopak_app/view/buy/design/count_of_workers.dart';
import 'package:poopak_app/view/date_and_time/date/date_vmodel.dart';
import 'package:poopak_app/view/date_and_time/time/time_vmodel.dart';
import 'package:poopak_app/view/map_location/address_vmodel.dart';
import 'package:poopak_app/view/map_location/view/address/address_bottom_sheet_vmodel.dart';
import 'package:provider/provider.dart';

import 'design/customer_gender.dart';
import 'design/worker_gender.dart';
import 'design/IsEmptyWidget.dart';
import 'design/bedrooms_and_bathrooms.dart';
import 'design/countOfFloor.dart';
import 'design/extraJobs.dart';

class OrderingPage extends StatelessWidget {
  final GlobalKey<NavigatorState> orderingKey;
  final ProductItem product;
  final Function callBack;

  OrderingPage(this.orderingKey, this.product, this.callBack);

  final ScrollController scrollController = ScrollController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: _NextButton(orderingKey),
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
                  padding: const EdgeInsets.all(20).copyWith(top: 10, right: 8),
                  shrinkWrap: true,
                  children: [
                    ...callBack(false),
                    ...callBack(true),
                  ],
                ),
                if (product.option
                    .any((element) => element.containsKey("genderWidget")))
                  WorkerGender(),
                if (product.option
                    .any((element) => element.containsKey("dutyWidget")))
                  CountOfWorkers(),
                if (product.option
                    .any((element) => element.containsKey("dutyWidget")))
                  CustomerGender(),
                if (product.option
                    .any((element) => element.containsKey("isEmptyRoomWidget")))
                  IsEmptyRoom(),
                if (product.option
                    .any((element) => element.containsKey("countOfFloors")))
                  CountOfFloors(),
                if (product.option
                    .any((element) => element.containsKey("dutyWidget")))
                  BedroomsAndBathrooms(),
                if (product.option
                    .any((element) => element.containsKey("extra")))
                  ExtraWorks(product.option
                      .firstWhere((element) => element['type'] == 4)),
                SizedBox(
                  height: 200,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NextButton extends StatelessWidget {
  _NextButton(this.materialKey);

  final GlobalKey<NavigatorState> materialKey;

  @override
  Widget build(BuildContext context) {
    return CustomRaisedButton(
        color: Theme.of(context).colorScheme.secondary,
        textColor: Colors.white,
        text: "تایید",
        onPress: () async {
          final value =
              Provider.of<BuyVModel>(context, listen: false);
          var user = Provider.of<UserVModel>(context, listen: false);

          if (value.validator.isNotEmpty) {
            Fluttertoast.showToast(msg: "تمامی بخش ها باید وارد شوند");
            return;
          }
//        if (user.user == null) {
//          Fluttertoast.showToast(msg: "ابتدا وارد شوید");
//          await customAlartDialog(context);
//
//          return;
//        }

          Navigator.of(materialKey.currentContext!).push(PageTransition(
              settings: RouteSettings(arguments: materialKey),
              child: Container(
                child: MultiProvider(providers: [
                  ChangeNotifierProvider(create: (_) => CityVModel()),
                  ChangeNotifierProvider.value(
                    value: Provider.of<UserVModel>(context, listen: false),
                  ),
                  ChangeNotifierProvider(create: (_) => TimeVModel()),
                  ChangeNotifierProvider(create: (_) => DateVModel()),
                  ChangeNotifierProvider(
                    create: (_) => AddressVModel(),
                  ),
                  ChangeNotifierProvider(
                    create: (_) => AddressBottomSheetVModel(),
                  ),
                ], child: LocationAndTime()),
              ),
              type: PageTransitionType.fade));

          value.pageCounter++;
        });
  }
}
