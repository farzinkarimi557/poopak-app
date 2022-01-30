import 'package:flutter/material.dart';
import 'package:poopak_app/helpers/const.dart';
import '../buy_vmodel.dart';
import 'package:provider/provider.dart';

class CountOfWorkers extends StatelessWidget {
  void set(BuildContext context,int index) {
    var valuable = Provider.of<BuyVModel>(context, listen: false);
    valuable.validator.removeWhere((element) => element=="تعداد خدمات دهنده");

    valuable.deleteSession("تعداد خدمات دهنده");
    return valuable.addSession("تعداد خدمات دهنده", index );
  }

  @override
  Widget build(BuildContext context) {
    var valuable = Provider.of<BuyVModel>(context, listen: false);
    if (valuable.session["تعداد خدمات دهنده"] == null) {
      valuable.validator.add("تعداد خدمات دهنده");
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Text(
            'چه تعداد خدمات دهنده نیاز دارید؟',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        Container(
          height: 55,
          child: ListView(
            physics: BouncingScrollPhysics(),
            scrollDirection: Axis.horizontal,
            children: List.generate(
                3,
                (index) => Selector<BuyVModel, int?>(
                      selector: (_, changeNotifier) =>
                          changeNotifier.session["تعداد خدمات دهنده"],
                      builder: (context, value, child) {
                        return ListOfNumberGenerator(
                          value: value,
                          index: index + 1,
                          set: set,
                        );
                      },
                    )),
          ),
        ),
      ],
    );
  }
}
