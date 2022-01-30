

import 'package:poopak_app/model/city.dart';

abstract class CityAPI{
  Future<List<City>?> getCities();

}