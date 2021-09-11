import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:poopak_app/main.dart';
import 'package:poopak_app/providers/searchLocationProvider.dart';
import 'package:provider/provider.dart';
import 'package:latlong2/latlong.dart';

class BigModeSearch extends StatefulWidget {
  BigModeSearch(this.action, this.controller);

  final MapController controller;
  final Function action;

  @override
  _BigModeSearchState createState() => _BigModeSearchState();
}

class _BigModeSearchState extends State<BigModeSearch> {
  TextEditingController _editingController = TextEditingController();

  @override
  void didChangeDependencies() {
    var valuable = Provider.of<LocationSearchProvider>(context, listen: false);

    _editingController.addListener(() {
      _editingController.text.isEmpty
          ? valuable.closeClear = CloseClear.close
          : valuable.closeClear = CloseClear.clear;
    });

    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    var valuable = Provider.of<LocationSearchProvider>(context, listen: false);

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Container(
        color: Colors.white,
        height: ResponsiveApp().mq.size.height,
        width: ResponsiveApp().mq.size.width,
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: ResponsiveApp().mq.size.height * 0.025,
              ),
              Container(
                width: ResponsiveApp().mq.size.width,
                padding: EdgeInsets.symmetric(horizontal: 22),
                child: Row(
                  children: [
                    Selector<LocationSearchProvider, CloseClear>(
                      builder: (context, value, child) {
                        return valuable.closeClear == CloseClear.close
                            ? IconButton(
                              onPressed: () => widget.action.call(),
                              icon: Icon(
                                  EvaIcons.chevronRight,
                                  size: 30,
                                ),
                            )
                            : IconButton(
                          onPressed: ()=>_editingController.clear(),
                              icon: Icon(
                                  EvaIcons.close,
                                  size: 30,
                                ),
                            );
                      },
                      selector: (_, cNotifier) => cNotifier.closeClear,
                    ),
                    SizedBox(
                      width: 16,
                    ),
                    Expanded(
                      child: TextField(

                        onChanged: (value) async {
                          valuable.error = await valuable.getData(
                              _editingController.text,
                              widget.controller.center);
                        },
                        controller: _editingController,
                        decoration: InputDecoration(
                            hintText: "جستجو", border: InputBorder.none),
                      ),
                    ),
                  ],
                ),
              ),
              Divider(
                height: 10,
                color: Colors.deepPurple,
              ),
              Consumer<LocationSearchProvider>(
                builder: (_, __, ___) => valuable.error == true
                    ? Container(
                        height: ResponsiveApp().mq.size.height*0.8,
                        width: ResponsiveApp().mq.size.width,
                  child: Center(child: Text("خطا در اتصال"),),
                      )
                    : valuable.data["value"] == null
                        ? Container(
                            height: ResponsiveApp().mq.size.height*0.5,
                            width: ResponsiveApp().mq.size.width,
                  child: Center(child: Icon(FontAwesomeIcons.searchLocation,size: 200,color: Colors.black.withOpacity(0.1),),),

                )
                        : Container(
                            height: ResponsiveApp().mq.size.height * 0.8,
                            width: ResponsiveApp().mq.size.width,
                            child: ListView.builder(
                              padding: EdgeInsets.symmetric(
                                  vertical: 10, horizontal: 5),
                              itemCount: valuable.data["odata.count"],
                              itemBuilder: (context, index) {
                                return Card(
                                  elevation: 2,
                                  child: ListTile(
                                      onTap: () {
                                        widget.controller.move(
                                            LatLng(
                                                valuable.data["value"][index]
                                                    ["geom"]["coordinates"][1],
                                                valuable.data["value"][index]
                                                    ["geom"]["coordinates"][0]),
                                            15);
                                        widget.action.call();
                                      },
                                      subtitle: Text(valuable.data["value"]
                                          [index]["address"]),
                                      leading: Icon(
                                        FontAwesomeIcons.searchLocation,
                                        size: 24,
                                      ),
                                      title: Text(
                                        valuable.data["value"][index]
                                                    ["title"] !=
                                                null
                                            ? valuable.data["value"][index]
                                                ["title"]
                                            : valuable.data["value"][index]
                                                ["city"],
                                      )),
                                );
                              },
                            ),
                          ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
