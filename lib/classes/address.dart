import 'package:latlong2/latlong.dart';

class UserAddress {
  String addressEntered;
  String provinceCity;
  String name;
  LatLng latLng;

  UserAddress(
      {required this.addressEntered,
      required this.latLng,
      required this.name,
      required String this.provinceCity});
}
