
import 'package:flutter/material.dart';
import 'package:poopak_app/helpers/const.dart';

class BuyValuableNotifier extends ChangeNotifier {
  Building _selectedBuilding = Building.house;
  int _selectedHourTime=0;
  int _selectedCountOfProf=0;
  int _numberOfBuildingFloors=0;
  Gender _selectedGender=Gender.man;
  Gender _selectedGenderCustomer=Gender.man;
  TypeTime _selectedTypeTime=TypeTime.day;
  bool _isEmptyRoom=false;
  String dateTime='تاریخ مشتری';
  List<String> requiredServices=[];
  String sizeOfRoom='';
  String periodicService='';
  int _periodicCount=0;
  String typeOfCeremony='';
  String countOfEaters='';
  String typeOfPest='';
  String typeOfSick='';


  int get periodicCount=>_periodicCount;
  int get numberOfBuildingFloors=>_numberOfBuildingFloors;
  Building get selectedBuilding => _selectedBuilding;
  int get selectedHourTime=> _selectedHourTime;
  int get selectedCountOfProf=> _selectedCountOfProf;
  Gender get selectedGender=>_selectedGender;
  Gender get selectedGenderCustomer=>_selectedGenderCustomer;
  TypeTime get selectedTypeTime=>_selectedTypeTime;
  bool get isEmptyRoom=>_isEmptyRoom;

  set periodicCount(int index){
    _periodicCount=index;
    notifyListeners();
  }
  set numberOfBuildingFloors(int index){
    _numberOfBuildingFloors=index;
    notifyListeners();
  }
  set isEmptyRoom(bool booll){
    _isEmptyRoom=booll;
    notifyListeners();
  }

  set selectedTypeTime(TypeTime time){
    _selectedTypeTime=time;
    notifyListeners();
  }

   set selectedGender (Gender gender){
    _selectedGender=gender;
    notifyListeners();
  }


  set selectedGenderCustomer(Gender gender){
    _selectedGenderCustomer=gender;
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