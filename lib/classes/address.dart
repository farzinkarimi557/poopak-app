import 'package:latlong2/latlong.dart';

class UserAddress {
  String addressEntered;
  String provinceCity;
  String name;
  LatLng latLng;

  UserAddress({String address, LatLng latLng,String name,String provinceCity}) {
    addressEntered = address;
    this.latLng = latLng;
    this.name=name;
    this.provinceCity=provinceCity;
  }

}
