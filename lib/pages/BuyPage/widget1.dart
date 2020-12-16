import 'package:flutter/material.dart';
import 'package:poopak_app/pages/BuyPage/BuildingWidget.dart';
import 'package:poopak_app/pages/BuyPage/CustomerWidget.dart';
import 'package:poopak_app/pages/BuyPage/DutyWidget.dart';
import 'package:poopak_app/pages/BuyPage/GenderWidget.dart';
import 'package:poopak_app/pages/BuyPage/TypeTimeWidget.dart';



Widget widget1 (double height,double width,ScrollController scrollController){
  return  Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      body: Container(
          child: ListView(
            physics:  BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
            controller: scrollController,
            children: [
              ...BuildingWidget(),
              SizedBox(
                height: 10,
              ),
              ...DutyWidget(),
              ...GenderWidget(),
              ...GenderWidgetCustomer(),
              ...typeTimeWidget()


            ],
          ),
        ),
    ),
  );

}