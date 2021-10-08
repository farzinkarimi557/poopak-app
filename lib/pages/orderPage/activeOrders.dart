import 'package:flutter/material.dart';
import 'package:poopak_app/pages/orderPage/orderShow.dart';
import 'package:poopak_app/providers/ordersProvider.dart';
import 'package:provider/provider.dart';

class Tap1 extends StatefulWidget {
  @override
  _Tap1State createState() => _Tap1State();
}

class _Tap1State extends State<Tap1> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    var _ordersProvider = Provider.of<OrdersProvider>(context, listen: false);

    return FutureBuilder(
      future: _ordersProvider.loadOrders(),
      builder: (context, snapshot) => snapshot.connectionState ==
              ConnectionState.waiting
          ? Center(child: CircularProgressIndicator())
          : _ordersProvider.orders.length > 0
              ? Container(
                  child: ListView(
                    children: List.generate(
                      _ordersProvider.orders.length,
                      (index) {
                        final tempOrder = _ordersProvider.indexOfOrder(index);
                        if (tempOrder != null)
                          return Card(
                            elevation: 5,
                            margin: EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            shape: RoundedRectangleBorder(
                                side: BorderSide(
                                    color: Theme.of(context)
                                        .accentColor
                                        .withOpacity(0.2)),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(15))),
                            child: ListTile(
                                onTap: () {
                                  Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) => OrderShow(tempOrder),
                                  ));
                                },
                                subtitle: Text(tempOrder.status),
                                trailing:
                                    Text("${tempOrder.price} هزار تومان "),
                                title: Text(tempOrder.type)),
                          );
                        else {
                          return Container();
                        }
                      },
                    ),
                  ),
                )
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Center(
                      child: Opacity(
                          opacity: 0.7,
                          child: Image.asset(
                            'assets/images/OrderPageImage.png',
                            scale: 2,
                          )),
                    ),
                    Text(' بدون سفارش  '),
                    Text('برای مشاهده ی سفارش های خود وارد شوید')
                  ],
                ),
    );
  }
}
