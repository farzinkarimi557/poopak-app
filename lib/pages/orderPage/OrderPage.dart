import 'package:flutter/material.dart';
import 'package:poopak_app/pages/orderPage/activeOrders.dart';
import 'package:poopak_app/pages/orderPage/orderHistory.dart';
import 'package:poopak_app/providers/ordersProvider.dart';
import 'package:poopak_app/services/AuthProvider.dart';
import 'package:provider/provider.dart';

class OrderPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var userService = Provider.of<UserServices>(context, listen: false);

    return SafeArea(
      child: DefaultTabController(
        length: 2,
        child: Scaffold(
          backgroundColor: Theme.of(context).backgroundColor,
            resizeToAvoidBottomInset: false,
          appBar: TabBar(labelColor: Colors.black, tabs: [
            Tab(
              text: 'سفارش های فعال',
            ),
            Tab(
              text: 'سفارش های گذشته',
            )

          ],indicatorColor: Colors.black,automaticIndicatorColorAdjustment: true,),
          body: TabBarView(physics: BouncingScrollPhysics(), children: [
            ChangeNotifierProvider(
                create: (context) => OrdersProvider(), child: Tap1()),
            Tap2()
          ]),
        ),
      ),
    );
  }
}




