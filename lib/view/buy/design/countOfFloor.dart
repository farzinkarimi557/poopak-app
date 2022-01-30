import 'package:flutter/material.dart';
import 'package:poopak_app/helpers/const.dart';
import '../buy_vmodel.dart';
import 'package:provider/provider.dart';

class CountOfFloors extends StatelessWidget {


  void set(BuildContext context, int index) {
    var valuable = Provider.of<BuyVModel>(context, listen: false);

    valuable.validator.removeWhere((element) => element=="تعداد طبقات");
    valuable.deleteSession("تعداد طبقات");
    return valuable.addSession("تعداد طبقات", index);
  }

  @override
  Widget build(BuildContext context) {
    var valuable = Provider.of<BuyVModel>(context, listen: false);
    if (valuable.session["تعداد طبقات"] == null) {
      valuable.validator.add("تعداد طبقات");
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Text(
            'ساختمان شما چند طبقه است؟',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        Container(
          height: 56,
          child: ListView(
            physics: BouncingScrollPhysics(),
            scrollDirection: Axis.horizontal,
            children: List.generate(
                7,
                (index) => Selector<BuyVModel, int?>(
                      selector: (_, changeNotifier) =>
                          changeNotifier.session["تعداد طبقات"],
                      builder: (context, value, child) {
                        return ListOfNumberGenerator(
                            value: value,
                            index: index + 1,
                            set: set);
                      },
                    )),
          ),
        ),
      ],
    );
  }
}
