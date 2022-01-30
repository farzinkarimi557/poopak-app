import 'package:flutter/material.dart';
import 'package:poopak_app/helpers/plus_and_minus_button.dart';
import 'package:poopak_app/view/buy/buy_vmodel.dart';
import 'package:provider/provider.dart';
import 'package:tuple/tuple.dart';
import '../../main.dart';

class BedroomsAndBathrooms extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var valuable = Provider.of<BuyVModel>(context, listen: false);
    if (valuable.session["حمام"] == null) {
      valuable.session["حمام"]=0;
      valuable.session["سرویس بهداشتی"]=0;
    }
    return Column(
      children: [
        Container(
          width: ResponsiveApp().mq.size.width,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("حمام", style: TextStyle(fontWeight: FontWeight.bold)),
              SizedBox(
                child: Text(
                  "سرویس بهداشتی",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                width: ResponsiveApp().mq.size.width / 2,
              )
            ],
          ),
        ),
        SizedBox(
          height: 8,
        ),
        Selector2<BuyVModel, BuyVModel, Tuple2<int, int>>(
          selector: (p0, p1, p2) =>
              Tuple2(p1.session["حمام"], p2.session["سرویس بهداشتی"]),
          builder: (context, value, child) => Container(
            width: ResponsiveApp().mq.size.width,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Container(
                    width: ResponsiveApp().mq.size.width / 2,
                    child: UnconstrainedBox(
                        alignment: Alignment.centerRight,
                        child: PlusAndMinusButton(
                            name: "حمام",
                            index: value.item1,
                            changeIndex: _changeIndex))),
                PlusAndMinusButton(
                    name: "سرویس بهداشتی",
                    index: value.item2,
                    changeIndex: _changeIndex)
              ],
            ),
          ),
        )
      ],
    );
  }
}

void _changeIndex(BuildContext context,  String key,int index) {
  final buyVModel = Provider.of<BuyVModel>(context, listen: false);
  buyVModel.deleteSession(key);
  buyVModel.addSession(key, index);
}
