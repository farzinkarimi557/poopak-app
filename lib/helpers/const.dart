import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:provider/provider.dart';

enum auth { signIn, signUp }
enum Gender { man, woman }
enum Building { house, office }
enum TypeTime{day,night,twentyFourHour}

final spinkit = SpinKitFadingCube(
  color: Colors.white,
  size: 50.0,
);
final selectedGenderBorder = Border.all(color: Colors.deepPurple, width: 2);

final unselectedGenderBorder = Border.all(color: Colors.grey[300], width: 2);

Widget buildingSelect(
    {
      Building value,
      BuildContext context,
    Building building,
    String title,
    IconData icon,
    IconData outlineIcon}) {
  var valuable = Provider.of<BuyValuableNotifier>(context, listen: false);

  return AnimatedContainer(
    decoration: BoxDecoration(
        border: value == building
            ? selectedGenderBorder
            : unselectedGenderBorder,
        color: value == building
            ? Colors.deepPurple
            : Colors.transparent,
        borderRadius: BorderRadius.circular(15),
        boxShadow: []),
    duration: Duration(milliseconds: 200),
    child: TextButton(
      child: Column(
        children: [
          Icon(
            value == building ? icon : outlineIcon,
            color:
                value == building ? Colors.white : Colors.grey,
            size: 45,
          ),
          Text(
            title,
            style: TextStyle(
                fontWeight: FontWeight.bold,
                color: value == building
                    ? Colors.white
                    : Colors.grey,
                fontSize: 18),
          ),
        ],
      ),
      onPressed: () {
        if (value == building)
          return null;
        else {
          valuable.changeBuilding(building);
        }
      },
    ),
  );
}

Widget timeButtonSelect(
    {int value, int index, BuildContext context, String type}) {
  var valuable = Provider.of<BuyValuableNotifier>(context, listen: false);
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
        (index + 2).toString(),
        style: TextStyle(
            fontWeight: FontWeight.bold,
            color: value == index ? Colors.white : Colors.grey,
            fontSize: 17),
      ),
      onPressed: () {
        if (value == index)
          return null;
        else {
          if (type == 'hourTime') valuable.changeHourTime(index);
          if (type == 'countProf') valuable.changeCountOfProf(index);

        }
      },
    ),
  );
}

Widget genderSelect(
    {BuildContext context,
      Gender value,
      String title,
      Gender gender,
      IconData icon,}) {
  var valuable = Provider.of<BuyValuableNotifier>(context, listen: false);

  return AnimatedContainer(
    decoration: BoxDecoration(
        border: value == gender
            ? selectedGenderBorder
            : unselectedGenderBorder,
        color: value == gender
            ? Colors.deepPurple
            : Colors.transparent,
        borderRadius: BorderRadius.circular(15),
        boxShadow: []),
    duration: Duration(milliseconds: 200),
    child: TextButton(
      child: Column(
        children: [
          Icon(
            icon ,
            color:
            value == gender ? Colors.white : Colors.grey,
            size: 45,
          ),
          FittedBox(

            child: Text(
              title,
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: value == gender
                      ? Colors.white
                      : Colors.grey,
                  fontSize: 18),
            ),
          ),
        ],
      ),
      onPressed: () {
        if (value == gender)
          return null;
        else {
          valuable.selectedGender=gender;
        }
      },
    ),
  );
}
Widget genderSelectCustomer(
    {BuildContext context,
      Gender value,
      String title,
      Gender gender,
      IconData icon,}) {
  var valuable = Provider.of<BuyValuableNotifier>(context, listen: false);

  return AnimatedContainer(
    decoration: BoxDecoration(
        border: value == gender
            ? selectedGenderBorder
            : unselectedGenderBorder,
        color: value == gender
            ? Colors.deepPurple
            : Colors.transparent,
        borderRadius: BorderRadius.circular(15),
        boxShadow: []),
    duration: Duration(milliseconds: 200),
    child: TextButton(
      child: Column(
        children: [
          Icon(
            icon ,
            color:
            value == gender ? Colors.white : Colors.grey,
            size: 45,
          ),
          FittedBox(

            child: Text(
              title,
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: value == gender
                      ? Colors.white
                      : Colors.grey,
                  fontSize: 18),
            ),
          ),
        ],
      ),
      onPressed: () {
        if (value == gender)
          return null;
        else {
          valuable.selectedGenderCustomer=gender;
        }
      },
    ),
  );
}

Widget serviceTypeTime(
    {BuildContext context,
      TypeTime value,
      String title,
      TypeTime type,
      IconData icon,}) {
  var valuable = Provider.of<BuyValuableNotifier>(context, listen: false);

  return AnimatedContainer(
    decoration: BoxDecoration(
        border: value == type
            ? selectedGenderBorder
            : unselectedGenderBorder,
        color: value == type
            ? Colors.deepPurple
            : Colors.transparent,
        borderRadius: BorderRadius.circular(15),
        boxShadow: []),
    duration: Duration(milliseconds: 200),
    child: TextButton(
      child: Column(
        children: [
          Icon(
            icon ,
            color:
            value == type ? Colors.white : Colors.grey,
            size: 45,
          ),
          FittedBox(

            child: Text(
              title,
              style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: value == type
                      ? Colors.white
                      : Colors.grey,
                  fontSize: 18),
            ),
          ),
        ],
      ),
      onPressed: () {
        if (value == type)
          return null;
        else {
          valuable.selectedTypeTime=type;
        }
      },
    ),
  );
}
