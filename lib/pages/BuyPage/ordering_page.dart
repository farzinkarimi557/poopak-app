import 'package:flutter/material.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:poopak_app/classes/Products.dart';
import 'package:poopak_app/helpers/const.dart';
import '../../view/main.dart';
import 'package:poopak_app/pages/BuyPage/BuySetTime.dart';
import 'package:poopak_app/pages/BuyPage/MultiSelectWidget.dart';
import 'package:poopak_app/pages/BuyPage/singleWidget.dart';
import 'package:poopak_app/pages/BuyPage/w1Widgets/CustomerWidget.dart';
import 'package:poopak_app/pages/BuyPage/w1Widgets/DutyWidget.dart';
import 'package:poopak_app/pages/BuyPage/w1Widgets/GenderWidget.dart';
import 'package:poopak_app/pages/BuyPage/w1Widgets/IsEmptyWidget.dart';
import 'package:poopak_app/pages/BuyPage/w1Widgets/NextPrevButton.dart';
import 'package:poopak_app/pages/BuyPage/w1Widgets/TypeTimeWidget.dart';
import 'package:poopak_app/pages/BuyPage/w1Widgets/bedrooms.dart';
import 'package:poopak_app/pages/BuyPage/w1Widgets/countOfFloor.dart';
import 'package:poopak_app/pages/BuyPage/w1Widgets/extraJobs.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:provider/provider.dart';


class OrderingPage extends StatelessWidget {
  final GlobalKey<NavigatorState> orderingKey;
  final BuildContext ctx;
final ProductItem product;
  final Function callBack;
  OrderingPage(this.ctx,this.orderingKey,this.product,this.callBack);


  final ScrollController scrollController=ScrollController();








  @override
  Widget build(BuildContext context) {

    return Scaffold(
      bottomNavigationBar: NextPrevWidget(
        materialKey: orderingKey,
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
                    ...callBack(false),
                    ...callBack(true),
                  ],
                ),
                if (product.option.any((element) =>
                    element.containsKey("genderWidget")))
                  ...GenderWidget(context),
                if (product.option.any((element) =>
                    element.containsKey("dutyWidget")))
                  ...workerNumber(context),
                if (product.option.any((element) =>
                    element
                        .containsKey("genderWidgetCustomer")))
                  ...GenderWidgetCustomer(context),
                if (product.option.any((element) =>
                    element.containsKey("typeTimeWidget")))
                  ...typeTimeWidget(context),
                if (product.option.any((element) =>
                    element.containsKey("isEmptyRoomWidget")))
                  ...IsEmptyRoomWidget(context),
                if (product.option.any((element) =>
                    element.containsKey("countOfFloors")))
                  ...countOfFloors(context),
                if (product.option.any((element) =>
                    element.containsKey("dutyWidget")))
                  ...bedroomsAndBathrooms(context),
                if (product.option.any((element) =>
                    element.containsKey("extraWork")))
                  ...extraJobs(
                      context,
                      product.option.firstWhere(
                              (element) => element['type'] == 4)),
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
