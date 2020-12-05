import 'package:flutter/material.dart';
import 'package:poopak_app/helpers/const.dart';

class BuyValuableNotifier extends ChangeNotifier {
  Building _selectedBuilding = Building.house;
  int _selectedHourTime=0;
  int _selectedCountOfProf=0;
  Gender _selectedGender;

  Building get selectedBuilding => _selectedBuilding;
  int get selectedHourTime=> _selectedHourTime;
  int get selectedCountOfProf=> _selectedCountOfProf;
  Gender get selectedGender=>_selectedGender;

  void changeGender(Gender gender){
    _selectedGender=gender;
    notifyListeners();
  }

  void changeBuilding(Building newBuilding) {
    _selectedBuilding= newBuilding;
    notifyListeners();

  }

  void changeHourTime(int index){
    _selectedHourTime=index;
    notifyListeners();

  }
  void changeCountOfProf(int index){
    _selectedCountOfProf=index;
    notifyListeners();

  }
}