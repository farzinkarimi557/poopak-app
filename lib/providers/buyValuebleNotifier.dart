import 'package:flutter/material.dart';
import 'package:poopak_app/classes/Time.dart';
import 'package:poopak_app/helpers/const.dart';

class BuyValuableNotifier extends ChangeNotifier {
  Map<String, dynamic> _session = {};
  List<String> validator = [];
  int _pageCounter = 0;
  Building? _selectedBuilding;

  Gender? _selectedGender;

  Gender? _selectedGenderCustomer;

  TypeTime? _selectedTypeTime;
  bool? _isEmptyRoom;
  int? _selectedCountOfProf;
  int? _numberOfBuildingFloors;
  String? _location;
  int? _periodicCount;
  int? _selectedHourTime;
  String? _caption;
  Map<String, String> _singleWidget = {};
  Map<String, List<String>> _multiSelectWidget = {};
  List<String> _dateTime = [];
  List<String> _extraServiceWidget = [];
  Clock _time = Clock(hour: 8, minute: 0);

//  List<dynamic> _cacheOption=[];

//  List<dynamic>cacheOption=[];
//  set setOption(Map<String,dynamic> buffer){
//    _cacheOption.add(buffer);
//    notifyListeners();
//  }
//

  Map<String, dynamic> get session => _session;

  set session(Map<String, dynamic> s) {
    _session = s;
    notifyListeners();
  }

  void addSession(String key, dynamic value) {
    Map<String, dynamic> buffer = {key: value};

    _session.addEntries(buffer.entries);

    notifyListeners();
  }

  void deleteSession(String key) {
    _session.remove(key);

    notifyListeners();
  }

  void deleteSessionSingleSelectListTile(String key, String key2) {
    _session[key][key2] = "";

    notifyListeners();
  }

  void deleteSessionMultiSelectListTile(String key, String key2, String value) {
    _session[key][key2] = [..._session[key][key2]];
    _session[key][key2].remove(value);

    notifyListeners();
  }

  List<String> get dateTime => _dateTime;

  String getSingleDateTime(int index) {
    if (_dateTime.length <= index)
      return "";
    else
      return _dateTime[index];
  }

  int? get selectedHourTime => _selectedHourTime;

//

  set selectedHourTime(int? time) {
    _selectedHourTime = time;
    notifyListeners();
  }

  int get pageCounter => _pageCounter;

  String? get caption => _caption;

  Map<String, List<String>> get multiSelectWidget => _multiSelectWidget;

  Clock get time => _time;

  List<String> get extraServiceWidget => _extraServiceWidget;

  Map<String, String> get singleWidget => _singleWidget;

  String? get location => _location;

  int? get periodicCount => _periodicCount;

  int? get numberOfBuildingFloors => _numberOfBuildingFloors;

  Building? get selectedBuilding => _selectedBuilding;

  int? get selectedCountOfProf => _selectedCountOfProf;

  Gender? get selectedGender => _selectedGender;

  Gender? get selectedGenderCustomer => _selectedGenderCustomer;

  TypeTime? get selectedTypeTime => _selectedTypeTime;

  bool? get isEmptyRoom => _isEmptyRoom;

//

  set pageCounter(int index) {
    _pageCounter = index;
    notifyListeners();
  }

  set location(String? l) {
    _location = l;
    notifyListeners();
  }

  set caption(String? c) {
    _caption = c;
    notifyListeners();
  }

  set time(Clock t) {
    _time = t;
    notifyListeners();
  }

  set dateTime(List<String> dateTime) {
    _dateTime = dateTime;
    notifyListeners();
  }

  void chooseDateTime(String date, int index) {
    _dateTime.length == 0
        ? _dateTime = [..._dateTime, date]
        : index == _dateTime.length
            ? _dateTime = [..._dateTime, date]
            : _dateTime[index] = date;
    notifyListeners();
  }

  void addDateTime(String date) {
    _dateTime.add(date);
    notifyListeners();
  }

  void deleteDateTime(String date) {
    _dateTime[_dateTime.indexOf(date)] = "";
    notifyListeners();
  }

  void deleteDateTimeRemove(int index) {
    _dateTime.removeAt(index);
    notifyListeners();
  }

  void multiSelectWidgetSet(String string, String key) {
    multiSelectWidget[key]!.add(string);
    notifyListeners();
  }

  void multiSelectWidgetDelete(String string, String key) {
    multiSelectWidget[key]!.remove(string);
    notifyListeners();
  }

  void extraServiceWidgetSet(String string) {
    _extraServiceWidget.add(string);
    notifyListeners();
  }

  void extraServiceWidgetDelete(String string) {
    _extraServiceWidget.remove(string);
    notifyListeners();
  }

  void singleWidgetSet(String string, String key) {
    _singleWidget[key] = string;

    notifyListeners();
  }

  void singleWidgetDelete(String key) {
    _singleWidget[key] = '';

    notifyListeners();
  }

//
  set periodicCount(int? index) {
    _periodicCount = index;
    notifyListeners();
  }

  set numberOfBuildingFloors(int? index) {
    _numberOfBuildingFloors = index;
    notifyListeners();
  }

  set isEmptyRoom(bool? booll) {
    _isEmptyRoom = booll;
    notifyListeners();
  }

  set selectedTypeTime(TypeTime? time) {
    _selectedTypeTime = time;
    notifyListeners();
  }

  set selectedGender(Gender? gender) {
    _selectedGender = gender;
    notifyListeners();
  }

  set selectedGenderCustomer(Gender? gender) {
    _selectedGenderCustomer = gender;
    notifyListeners();
  }

  void changeBuilding(Building newBuilding) {
    _selectedBuilding = newBuilding;
    notifyListeners();
  }

  set selectedCountOfProf(int? index) {
    _selectedCountOfProf = index;
    notifyListeners();
  }
}
