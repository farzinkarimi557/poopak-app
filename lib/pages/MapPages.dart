import 'dart:convert';
import 'package:animations/animations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_map/src/geo/crs/crs.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:modal_bottom_sheet/modal_bottom_sheet.dart';
import 'package:poopak_app/classes/address.dart';
import 'package:poopak_app/helpers/ScreenSize.dart';
import 'package:poopak_app/helpers/getAddress.dart';
import 'package:poopak_app/helpers/location.dart';
import 'package:poopak_app/main.dart';
import 'package:poopak_app/models/location/BiggerPage.dart';
import 'package:poopak_app/models/location/littlePage.dart';
import 'package:poopak_app/pages/BuyPage/w1Widgets/UserNewLocationModal.dart';
import 'package:poopak_app/providers/CityProvider.dart';
import 'package:poopak_app/providers/MapPageProvider.dart';
import 'package:poopak_app/providers/addressProvider.dart';
import 'package:poopak_app/providers/buyValuebleNotifier.dart';
import 'package:poopak_app/providers/searchLocationProvider.dart';
import 'package:poopak_app/services/AuthProvider.dart';
import 'package:provider/provider.dart';

class MapPage extends StatelessWidget {
  MapPage({this.selectedCityCode,this.userName});
  final String userName;
  final int selectedCityCode;

  @override
  Widget build(BuildContext context) {
    var addressProvider=Provider.of<AddressProvider>(context,listen: false);
    var valuable = Provider.of<MapPageProvider>(context, listen: false);

    final spinKit = SpinKitFadingCircle(
      color: Colors.white,
      size: 30.0,
    );
    final spinKit2 = SpinKitThreeBounce(
      color: Colors.white,
      size: 30.0,
    );
    return SafeArea(
      child: Scaffold(
        backgroundColor: Theme.of(context).backgroundColor,

        resizeToAvoidBottomInset: false,
        floatingActionButton: Selector<MapPageProvider, bool>(
          selector: (_, getting) => getting.gettingLocation,
          builder: (context, value, child) => Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              FloatingActionButton(
                onPressed: () async {
                  valuable.gettingLocation = true;
                  Position cache = await determinePosition();
                  valuable.gettingLocation = false;
                  valuable.controller
                      .move(LatLng(cache.latitude, cache.longitude), 10);
                },
                child: value ? spinKit : Icon(Icons.my_location),
              ),
              SizedBox(
                height: 10,
              ),
              Container(
                  width: ResponsiveApp().mq.size.width * 0.9,
                  decoration: BoxDecoration(
                      color: Theme.of(context).accentColor,
                      border: Border.all(color: Colors.white),
                      borderRadius: BorderRadius.circular(10)),
                  child: Selector<MapPageProvider, bool>(
                    selector: (_, verify) => verify.verifyingLocation,
                    builder: (context, value, child) => TextButton(
                      onPressed: () async {
                        valuable.verifyingLocation = true;
                        bool cache =
                            await valuable.verifyLocation(selectedCityCode);
                        valuable.verifyingLocation = false;

                        if (cache == true) {
                          var address = await getAddress(
                              lat: valuable.controller.center.latitude,
                              long: valuable.controller.center.longitude);
                          address["userName"]=userName;
                          showCupertinoModalBottomSheet(
                            expand: false,
                            bounce: true,
                            context: context,
                            builder: (context) => ChangeNotifierProvider.value(
                                value: addressProvider,
                                child: UserNewLocationModal(address)),
                          );
                        } else
                          Fluttertoast.showToast(
                              msg: "مکان انتخاب شده با شهر شما مغایرت دارد",
                              backgroundColor: Colors.red);
                      },
                      child: value == true
                          ? spinKit2
                          : Text(
                              'تایید مکان',
                              style: TextStyle(color: Colors.white),
                            ),
                    ),
                  )),
            ],
          ),
        ),
        body: Stack(
          children: [
            FlutterMap(
              mapController: valuable.controller,
              options: MapOptions(center: LatLng(35.729757025, 51.41730308)),
              layers: [
                TileLayerOptions(
                    urlTemplate:
                        'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
                    subdomains: ['a', 'b', 'c']),
              ],
            ),
            Center(
              child: Icon(
                FontAwesomeIcons.mapPin,
                size: 50,
                color: Colors.deepPurple,
              ),
            ),
            Padding(
              padding: EdgeInsets.only(top: 32, left: 10, right: 10),
              child: OpenContainer(
                transitionType: ContainerTransitionType.fadeThrough,
                transitionDuration: Duration(milliseconds: 500),
                closedBuilder: (context, action) {
                  return Container(child: LittleModeSearch());
                },
                openBuilder: (context, action) {
                  return SafeArea(
                    child: Container(
                        child: ChangeNotifierProvider(
                            create: (context) => LocationSearchProvider(),
                            child: BigModeSearch(action, valuable.controller))),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
