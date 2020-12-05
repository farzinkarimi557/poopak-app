import 'dart:ui';

import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:poopak_app/helpers/const.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:provider/provider.dart';

class BuyPage extends StatefulWidget {
  @override
  _BuyPageState createState() => _BuyPageState();
}

class _BuyPageState extends State<BuyPage> {
  ScrollController scrollController=ScrollController();
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        shadowColor: Colors.transparent,
        backgroundColor: Colors.transparent,
        leading: IconButton(
            icon: Icon(
              EvaIcons.arrowForward,
              color: Colors.black,
            ),
            onPressed: () => Navigator.of(context).pop()),
      ),
      body: Container(
        height: height,
        width: width,
        child: Stack(
          children: [
            Positioned(
              height: height*0.68,
              width: width * 0.96,
              top: height * 0.12,
              right: width * 0.04,
              child: Container(
                child: ListView(
                  physics:  BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
            controller: scrollController,
                  children: [
                    Text(
                      'نوع محل کدامیک می باشد؟',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),

                    SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(right: 32, left: 16),
                            child: Selector<BuyValuableNotifier, Building>(
                                selector: (_, changeNotifier) =>
                                    changeNotifier.selectedBuilding,
                                builder: (context, value, child) =>
                                    buildingSelect(
                                      context: context,
                                      value: value,
                                      title: 'مسکونی',
                                      building: Building.house,
                                      outlineIcon: EvaIcons.homeOutline,
                                      icon: EvaIcons.home,
                                    )),
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(left: 32, right: 16),
                            child: Selector<BuyValuableNotifier, Building>(
                                selector: (_, changeNotifier) =>
                                    changeNotifier.selectedBuilding,
                                builder: (context, value, child) =>
                                    buildingSelect(
                                      context: context,
                                      value: value,
                                      title: 'اداری',
                                      building: Building.office,
                                      outlineIcon: FontAwesomeIcons.building,
                                      icon: FontAwesomeIcons.solidBuilding,
                                    )),
                          ),
                        )
                      ],
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Text(
                        'کار چند ساعت طول میکشد؟',
                        style:
                            TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ),
                    Container(
                      height: 55,
                      child: ListView(
                        physics: BouncingScrollPhysics(),
                        scrollDirection: Axis.horizontal,
                        children: List.generate(
                            9,
                            (index) => Selector<BuyValuableNotifier, int>(
                                  selector: (_, changeNotifier) =>
                                      changeNotifier.selectedHourTime,
                                  builder: (context, value, child) {
                                    return timeButtonSelect(
                                        value: value,
                                        index: index,
                                        context: context,
                                        type: 'hourTime');
                                  },
                                )),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Text(
                        'چه تعداد خدمات دهنده نیاز دارید؟',
                        style:
                            TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ),
                    Container(
                      height: 55,
                      child: ListView(
                        physics: BouncingScrollPhysics(),
                        scrollDirection: Axis.horizontal,
                        children: List.generate(
                            3,
                            (index) => Selector<BuyValuableNotifier, int>(
                                  selector: (_, changeNotifier) =>
                                      changeNotifier.selectedCountOfProf,
                                  builder: (context, value, child) {
                                    return timeButtonSelect(
                                        value: value,
                                        index: index,
                                        context: context,
                                        type: 'countProf');
                                  },
                                )),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Text(
                        'خدمات دهنده شما آقا باشد یا خانم؟',
                        style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(right: 32, left: 16),
                            child: Selector<BuyValuableNotifier, Gender>(
                                selector: (_, changeNotifier) =>
                                    changeNotifier.selectedGender,
                                builder: (context, value, child) => genderSelect(
                                      context: context,
                                      value: value,
                                      title: 'آقا',
                                      gender: Gender.man,
                                      icon: FontAwesomeIcons.mars,
                                    )),
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(left: 16, right: 16),
                            child: Selector<BuyValuableNotifier, Gender>(
                                selector: (_, changeNotifier) =>
                                    changeNotifier.selectedGender,
                                builder: (context, value, child) => genderSelect(
                                      context: context,
                                      value: value,
                                      title: 'خانم',
                                      gender: Gender.woman,
                                      icon: FontAwesomeIcons.venus,
                                    )),
                          ),
                        ),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.only(right: 16, left: 32),
                            child: Selector<BuyValuableNotifier, Gender>(
                                selector: (_, changeNotifier) =>
                                    changeNotifier.selectedGender,
                                builder: (context, value, child) => genderSelect(
                                      context: context,
                                      value: value,
                                      title: 'فرقی نمیکند',
                                      gender: null,
                                      icon: EvaIcons.moreHorizotnalOutline,
                                    )),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Container(
               alignment: Alignment.bottomRight,
                width: width,
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                            decoration: BoxDecoration(
                                color: Theme.of(context).accentColor,
                                borderRadius: BorderRadius.circular(10)),
                            child: TextButton(
                              onPressed: () {},
                              child: Text(
                                'ثبت و ادامه',
                                style: TextStyle(color: Colors.white),
                              ),
                            )),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                            decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(color: Colors.black),
                                borderRadius: BorderRadius.circular(10)),
                            child: TextButton(
                              onPressed: () {
                                Navigator.of(context).pop();
                              },
                              child: Text(
                                'انصراف',
                                style: TextStyle(color: Colors.black),
                              ),
                            )),
                      ),
                    )
                  ],
                )),
            Container(
                color: Colors.grey[50],
                height: height * 0.11,
                alignment: Alignment.topRight,
                padding: EdgeInsets.only(right: 10),
                child: Text(
                  'جزئیات سرویس',
                  style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold),
                )),
          ],
        ),
      ),
    );
  }
}
