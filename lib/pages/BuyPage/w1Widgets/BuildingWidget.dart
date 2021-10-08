import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:poopak_app/helpers/const.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:provider/provider.dart';


List<Widget> BuildingWidget(BuildContext context){
  var valuable=Provider.of<BuyValuableNotifier>(context,listen: false);
  return [Text(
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
            child: Selector<BuyValuableNotifier, Building?>(
                selector: (_, changeNotifier) =>
                changeNotifier.selectedBuilding,
                builder: (context, value, child) =>
                    buildingSelect(
                      value: value,
                      title: 'مسکونی',
                      building: Building.house,
                      outlineIcon: EvaIcons.homeOutline,
                      icon: EvaIcons.home,
                      set: ()=>valuable.changeBuilding(Building.house)

                    )),
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(left: 32, right: 16),
            child: Selector<BuyValuableNotifier, Building?>(
                selector: (_, changeNotifier) =>
                changeNotifier.selectedBuilding,
                builder: (context, value, child) =>
                    buildingSelect(
                      value: value,
                      title: 'اداری',
                      building: Building.office,
                      outlineIcon: FontAwesomeIcons.building,
                      icon: FontAwesomeIcons.solidBuilding,
                        set: ()=>valuable.changeBuilding(Building.office)

                    )),
          ),
        )
      ],
    ),];

}
