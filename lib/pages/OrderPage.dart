import 'package:flutter/material.dart';


class OrderPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: DefaultTabController(

          length: 2, child: OrderPageDesign()),
    );
  }
}

class OrderPageDesign extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(

        appBar: TabBar(
          labelColor: Colors.black,

            tabs: [
          Tab(text: 'سفارش های فعال',),
          Tab(text:  'سفارش های گذشته',)
        ]),
        body: TabBarView(          physics: BouncingScrollPhysics(),
            children: [Tap1(),Tap2()]),
      ),
    );
  }
}


class Tap1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    print ('order page build called');
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Center(child: Opacity(
            opacity: 0.7,
            child: Image.asset('assets/images/OrderPageImage.png',scale:2,)),),
        Text('بدون سفارش فعال'),
        Text('برای مشاهده ی سفارش های خود وارد شوید')
      ],
    );
  }
}
class Tap2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(child: Center(child: Text('tab2'),),);
  }
}
