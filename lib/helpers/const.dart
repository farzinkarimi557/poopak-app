import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:provider/provider.dart';
import 'package:styled_widget/styled_widget.dart';

enum auth { signIn, signUp }
enum Gender { man, woman }
enum Building { house, office }
enum TypeTime { day, night, twentyFourHour }

final spinkit = SpinKitFadingCube(
  color: Colors.white,
  size: 50.0,
);
final selectedGenderBorder = Border.all(color: Colors.deepPurple, width: 2);

final unselectedGenderBorder =
    Border.all(color: Colors.grey.shade300, width: 2);

Widget buildingSelect(
    {var value,
    var building,
    required String title,
    required IconData icon,
    required IconData outlineIcon,
    required Function set}) {
  return AnimatedContainer(
    decoration: BoxDecoration(
      border: value == building ? selectedGenderBorder : unselectedGenderBorder,
      color: value == building ? Colors.deepPurple : Colors.transparent,
      borderRadius: BorderRadius.circular(15),
    ),
    duration: Duration(milliseconds: 200),
    child: TextButton(
      child: Column(
        children: [
          Icon(
            value == building ? icon : outlineIcon,
            color: value == building ? Colors.white : Colors.grey,
            size: 45,
          ),
          Text(
            title,
            style: TextStyle(
                fontWeight: FontWeight.bold,
                color: value == building ? Colors.white : Colors.grey,
                fontSize: 18),
          ),
        ],
      ),
      onPressed: () {
        if (value == building)
          return null;
        else
          set();
      },
    ),
  );
}

Widget timeButtonSelect(
    { int? value,
    required int index,
    required String type,
    required Function set}) {
  return AnimatedContainer(
    width: 55,
    margin: const EdgeInsets.symmetric(horizontal: 10),
    decoration: BoxDecoration(
        border: value == index ? selectedGenderBorder : unselectedGenderBorder,
        color: value == index ? Colors.deepPurple : Colors.transparent,
        borderRadius: BorderRadius.circular(35),
        boxShadow: []),
    duration: Duration(milliseconds: 200),
    child: TextButton(
      child: Text(
        (index).toString(),
        style: TextStyle(
            fontWeight: FontWeight.bold,
            color: value == index ? Colors.white : Colors.grey,
            fontSize: 17),
      ),
      onPressed: () {
        if (value == index)
          return null;
        else
          set();
      },
    ),
  );
}

Widget genderSelect({
  required var value,
  required String title,
  required var gender,
  required IconData icon,
  required Function set,
}) {
  return AnimatedContainer(
    decoration: BoxDecoration(
      border: value == gender ? selectedGenderBorder : unselectedGenderBorder,
      color: value == gender ? Colors.deepPurple : Colors.transparent,
      borderRadius: BorderRadius.circular(15),
    ),
    duration: Duration(milliseconds: 200),
    child: TextButton(
      child: Column(
        children: [
          Icon(
            icon,
            color: value == gender ? Colors.white : Colors.grey,
            size: 45,
          ),
          FittedBox(
            child: Text(
              title,
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: value == gender ? Colors.white : Colors.grey,
                  fontSize: 18),
            ),
          ),
        ],
      ),
      onPressed: () {
        if (value == gender)
          return null;
        else
          set();
      },
    ),
  );
}

Widget genderSelectCustomer(
    {required var value,
    required String title,
    required var gender,
    required IconData icon,
    required Function set}) {
  return AnimatedContainer(
    decoration: BoxDecoration(
        border: value == gender ? selectedGenderBorder : unselectedGenderBorder,
        color: value == gender ? Colors.deepPurple : Colors.transparent,
        borderRadius: BorderRadius.circular(15),
        boxShadow: []),
    duration: Duration(milliseconds: 200),
    child: TextButton(
      child: Column(
        children: [
          Icon(
            icon,
            color: value == gender ? Colors.white : Colors.grey,
            size: 45,
          ),
          FittedBox(
            child: Text(
              title,
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: value == gender ? Colors.white : Colors.grey,
                  fontSize: 18),
            ),
          ),
        ],
      ),
      onPressed: () {
        if (value == gender)
          return null;
        else {
          set();
        }
      },
    ),
  );
}

Widget serviceTypeTime({
  required BuildContext context,
   TypeTime? value,
  required String title,
  required TypeTime type,
  required IconData icon,
}) {
  var valuable = Provider.of<BuyValuableNotifier>(context, listen: false);

  return AnimatedContainer(
    decoration: BoxDecoration(
        border: value == type ? selectedGenderBorder : unselectedGenderBorder,
        color: value == type ? Colors.deepPurple : Colors.transparent,
        borderRadius: BorderRadius.circular(15),
        boxShadow: []),
    duration: Duration(milliseconds: 200),
    child: TextButton(
      child: Column(
        children: [
          Icon(
            icon,
            color: value == type ? Colors.white : Colors.grey,
            size: 45,
          ),
          FittedBox(
            child: Text(
              title,
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: value == type ? Colors.white : Colors.grey,
                  fontSize: 18),
            ),
          ),
        ],
      ),
      onPressed: () {
        if (value == type)
          return null;
        else {
          valuable.validator.remove("typeTimeWidget");
          valuable.selectedTypeTime = type;
        }
      },
    ),
  );
}

Widget singleWidgetListTile({
  required String value,
  required String title,
  required Function set,
  required Function delete,
}) {
  return AnimatedContainer(
    margin: value == title
        ? EdgeInsets.only(bottom: 5, top: 5, right: 20, left: 20)
        : EdgeInsets.only(bottom: 6, top: 6, right: 36, left: 36),
    decoration: BoxDecoration(
      border: value == title ? selectedGenderBorder : unselectedGenderBorder,
      color: value == title ? Colors.deepPurple : Colors.transparent,
      borderRadius: BorderRadius.circular(8),
    ),
    duration: Duration(milliseconds: 300),
    child: TextButton(
      child: FittedBox(
        child: Text(
          title,
          style: TextStyle(
              fontWeight: FontWeight.bold,
              color: value == title ? Colors.white : Colors.grey,
              fontSize: 16),
        ),
      ),
      onPressed: () {
        if (value == title)
          delete();
        else
          set();
      },
    ),
  );
}

Widget multiWidgetListTile(
    {required String title,
    required Function set,
    required Function delete,
    required List<String> value}) {
  return AnimatedContainer(
    margin: value.contains(title)
        ? EdgeInsets.only(bottom: 5, top: 5, right: 20, left: 20)
        : EdgeInsets.only(bottom: 6, top: 6, right: 36, left: 36),
    decoration: BoxDecoration(
      border:
          value.contains(title) ? selectedGenderBorder : unselectedGenderBorder,
      color: value.contains(title) ? Colors.deepPurple : Colors.transparent,
      borderRadius: BorderRadius.circular(8),
    ),
    duration: Duration(milliseconds: 300),
    child: TextButton(
      child: FittedBox(
        child: Text(
          title,
          style: TextStyle(
              fontWeight: FontWeight.bold,
              color: value.contains(title) ? Colors.white : Colors.grey,
              fontSize: 16),
        ),
      ),
      onPressed: () {
        if (value.contains(title))
          delete();
        else
          set();
      },
    ),
  );
}

Widget nextPrevButton(
    {required Function()? onPress,
    required Color color,
    required Color textColor,
    required String text}) {
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Container(
        width: double.maxFinite,
        decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.all(
              Radius.circular(10),
            ),
            border: Border.all(color: textColor)),
        child: TextButton(
          onPressed: onPress,
          child: Text(
            text,
            style: TextStyle(color: textColor),
          ),
        )),
  );
}

Widget extraWidgetCard(
    {required Function delete,
    required Function set,
    required Color color,
    required List<String> value,
    required List<dynamic> widget}) {
  bool selected = value.any((element) => element == widget[0]);
  return InkWell(
    onTap: () => selected ? delete() : set(),
    child: Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        color: selected ? Colors.white : Colors.white70,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(15)),
          side: BorderSide(color: selected ? color : Colors.grey, width: 4),
        ),
        child: Container(
          margin: EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            children: [
              Expanded(
                child: Image.network(
                  widget[1].toString(),
                  loadingBuilder: (context, child, loadingProgress) =>
                      loadingProgress != null
                          ? Center(child: CircularProgressIndicator())
                          : child,
                  color: selected ? color : Colors.grey,
                  errorBuilder: (context, error, stackTrace) =>
                      Center(child: Icon(Icons.close)),
                ),
                flex: 3,
              ),
              Expanded(
                child: FittedBox(
                  child: Text(
                    widget[0].toString(),
                    style: TextStyle(color: selected ? color : Colors.grey),
                  ),
                  fit: BoxFit.cover,
                ),
              )
            ],
          ),
          width: 50,
        ),
      ),
    ),
  );
}

Widget dateSelectButton(
    {required String text,
    required bool isSelected,
    required Color color,
    required Function()? onsSelect,
    IconData? icon}) {
  return RaisedButton(
    onPressed: onsSelect,
    child: Padding(
      padding: EdgeInsets.only(
          right: 8.0, top: 8, bottom: 8, left: icon != null ? 0 : 8),
      child: Row(
        children: [
          Text(
            text,
            style: TextStyle(
                color: isSelected ? Colors.white : Colors.grey,
                fontWeight: FontWeight.bold),
          ),
          icon != null
              ? Padding(
                  padding: const EdgeInsets.only(right: 8.0),
                  child: Icon(
                    icon,
                    color: isSelected ? Colors.white : Colors.grey,
                  ),
                )
              : SizedBox.shrink()
        ],
      ),
    ),
    color: isSelected ? color : Colors.transparent,
    elevation: 0,
    shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(10),
        side: BorderSide(color: isSelected ? Colors.transparent : Colors.grey)),
  );
}
