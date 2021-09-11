import 'dart:convert';
import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:poopak_app/helpers/const.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:provider/provider.dart';

List<Widget> extraJobs(BuildContext context, var works) {
  var valuable = Provider.of<BuyValuableNotifier>(context, listen: false);

  return [
    Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        'سرویس های اضافی',
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
    ),
    Container(
        height: 400,
        child: GridView.builder(
          physics: NeverScrollableScrollPhysics(),
          itemCount: works.length,
          gridDelegate:
              SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2),
          itemBuilder: (context, index) =>
              Selector<BuyValuableNotifier, int>(
            selector: (_, changeNotifier) => changeNotifier.extraServiceWidget.length,
            builder: (context, value, child) {
              return extraWidgetCard(
                  color: Theme.of(context).accentColor,
                  set: () =>
                      valuable.extraServiceWidgetSet(works["choose"][index][0]),
                  delete: () =>
                      valuable.extraServiceWidgetDelete(works["choose"][index][0]),
                  value: valuable.extraServiceWidget,
                  widget: works["choose"][index]);
            },
          ),
        )),
  ];
}
//FadeInImage.assetNetwork(
//placeholder: 'assets/images/grey.jpg',
//fit: BoxFit.cover,
//placeholderCacheHeight: 230,
//fadeInCurve: Curves.easeOutSine,
//placeholderCacheWidth:
//(MediaQuery.of(context).size.width).toInt(),
//image: works["choose"][index][1].toString(),
//fadeInDuration: Duration(milliseconds: 100),
//),
