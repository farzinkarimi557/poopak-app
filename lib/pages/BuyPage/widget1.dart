//import 'package:flutter/material.dart';
//import 'file:///I:/pflutter/poopak_app/lib/pages/BuyPage/w1Widgets/BuildingWidget.dart';
//import 'file:///I:/pflutter/poopak_app/lib/pages/BuyPage/w1Widgets/CustomerWidget.dart';
//import 'file:///I:/pflutter/poopak_app/lib/pages/BuyPage/w1Widgets/DutyWidget.dart';
//import 'file:///I:/pflutter/poopak_app/lib/pages/BuyPage/w1Widgets/GenderWidget.dart';
//import 'file:///I:/pflutter/poopak_app/lib/pages/BuyPage/w1Widgets/TypeTimeWidget.dart';
//import 'package:poopak_app/pages/BuyPage/w1Widgets/IsEmptyWidget.dart';
//import 'package:poopak_app/pages/BuyPage/w1Widgets/countOfFloor.dart';
//
//class Widget1 extends StatelessWidget {
//  Widget1(this.height, this.width, this.option);
//
//  final double height;
//  final double width;
//  ScrollController scrollController = ScrollController();
//  final List<dynamic> option;
//
//  @override
//  Widget build(BuildContext context) {
//    var type = option.where((element) => element['type'] == 1).toList();
//    return Directionality(
//      textDirection: TextDirection.rtl,
//      child: Scaffold(
//        backgroundColor: Theme.of(context).backgroundColor,
//
//        resizeToAvoidBottomInset: false,
//        body: Container(
//          padding: EdgeInsets.only(right: 15),
//          child: ListView(
//            physics:
//                BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
//            controller: scrollController,
//            children: [
//              if(type.where((element) => element['title']=='buildingWidget').isNotEmpty)
//                ...BuildingWidget(context),
//              SizedBox(
//                height: 10,
//              ),
//              if(type.where((element) => element['title']=='dutyWidget').isNotEmpty)
//                  ...DutyWidget(context),
//              if(type.where((element) => element['title']=='genderWidget').isNotEmpty)
//              ...GenderWidget(context),
//              if(type.where((element) => element['title']=='genderWidgetCustomer').isNotEmpty)
//              ...GenderWidgetCustomer(context),
//              if(type.where((element) => element['title']=='typeTimeWidget').isNotEmpty)
//                ...typeTimeWidget(),
//              if(type.where((element) => element['title']=='isEmptyRoomWidget').isNotEmpty)
//                ...IsEmptyRoomWidget(context),
//              if(type.where((element) => element['title']=='countOfFloors').isNotEmpty)
//                ...countOfFloors(context)
//            ],
//          ),
//        ),
//      ),
//    );
//  }
//}
