//import 'dart:math';
//
//import 'package:eva_icons_flutter/eva_icons_flutter.dart';
//import 'package:flutter/material.dart';
//import 'package:flutter/painting.dart';
//import 'package:http/http.dart' as http;
//import 'package:poopak_app/helpers/location.dart';
//import 'package:flutter_typeahead/flutter_typeahead.dart';
//
//class MapPage extends StatefulWidget {
//  @override
//  _MapPageState createState() => _MapPageState();
//}
//
//class _MapPageState extends State<MapPage> {
//  Locationdata location = Locationdat();
//  GoogleMapController _controller;
//  bool showSpinner = true;
//
//  CameraPosition kCameraInitial;
//
//  @override
//  void initState() {
//    super.initState();
//    getLocation();
//  }
//
//  Future<void> getLocation() async {
//    await location.getCurrentPosition();
//    kCameraInitial = CameraPosition(
//      target: LatLng(location.latitude, location.longitude),
//      zoom: 14.4746,
//    );
//    Future.delayed(Duration(seconds: 2)).then((value) => setState(() {
//      showSpinner = false;
//    }));
//  }
//
//
//
//  @override
//  Widget build(BuildContext context) {
//    return SafeArea(
//      child: Scaffold(
//        resizeToAvoidBottomInset: false,
//        body: showSpinner
//            ? kspinKit(context)
//            : Stack(children: [
//          GoogleMap(
//
//            zoomControlsEnabled: false,
//            initialCameraPosition: kCameraInitial,
//            onMapCreated: (controller) {
//              _controller = controller;
//            },
//            onCameraMove: (position) {
//              print(position);
//            },
//          ),
//          Center(
//            child: Icon(EvaIcons.pinOutline),
//          ),
//          Positioned(
//            right: 0,
//            top: 20,
//            child: Container(
//              padding: EdgeInsets.symmetric(horizontal: 15),
//              height: 50,
//              width: MediaQuery.of(context).size.width,
//              child: TypeAheadField(
//                transitionBuilder: (context, suggestionsBox, animationController) =>
//                    FadeTransition(
//                      child: suggestionsBox,
//                      opacity: CurvedAnimation(
//                          parent: animationController,
//                          curve: Curves.fastOutSlowIn
//                      ),
//                    ),
//
//                textFieldConfiguration: TextFieldConfiguration(
//
//                    style: DefaultTextStyle.of(context)
//                        .style
//                        .copyWith(color: Colors.black, fontSize: 15),
//                    decoration: InputDecoration(
//                      prefixIcon: Icon(
//                        Icons.search,
//                        color: Colors.black,
//                        size: 30,
//                      ),
//                      fillColor: Colors.white,
//                      filled: true,
//                      border: OutlineInputBorder(
//                          borderSide: BorderSide(
//                            color: Theme.of(context).accentColor,
//                          ),
//                          borderRadius:
//                          BorderRadius.all(Radius.circular(5))),
//                    )),
//                suggestionsCallback: (pattern) async {
//                  return await getLocationResult.getSuggestions(pattern);
//                },
//                itemBuilder: (context, suggestion) {
//                  return ListTile(
//                    title: Text(suggestion['name']),
//                    subtitle: Text('\$${suggestion['price']}'),
//                  );
//                },
//                onSuggestionSelected: (suggestion) {
//
//                },
//
//              ),
//            ),
//          ),
//          Positioned(child: buttonLogin(Theme.of(context).accentColor, (){}, 'ثبت و ادامه',context),bottom: 20,)
//        ]),
//      ),
//    );
//  }
//}
//class getLocationResult{
//
//
//  static Future<List> getSuggestions(String query) async {
//
//    await Future.delayed(Duration(seconds: 1));
//
//
//
//
//
//    String baseURL='https://maps.googleapis.com/maps/api/place/nearbysearch/json';
//    String type='(regions)';
//    String requast='$baseURL?input=$query&key=$apiKey&type:$type';
//
//    http.Response response=await http.get(requast);
//    print(response.body);
//    return List.generate(3, (index) {
//      return {'name': query + index.toString(), 'price': Random().nextInt(100)};
//    });
//  }}