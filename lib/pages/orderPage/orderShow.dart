import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:poopak_app/classes/order.dart';
import 'package:poopak_app/helpers/getAddress.dart';
import 'package:latlong2/latlong.dart';
import 'package:poopak_app/main.dart';

class OrderShow extends StatefulWidget {
  OrderShow(this._order);

  final Order _order;

  @override
  _OrderShowState createState() => _OrderShowState();
}

class _OrderShowState extends State<OrderShow> {
  MapController controller = MapController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void didChangeDependencies() async {
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Theme.of(context).backgroundColor,
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          title: Text("مشخصات سرویس"),
          backgroundColor: Theme.of(context).accentColor,
        ),
        body: Container(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: SingleChildScrollView(
            child: Column(
              textDirection: TextDirection.rtl,
              children: [
                Row(
                  children: [
                    widget._order.status == "در حال انجام"
                        ? Container(
                            height: 20,
                            width: 20,
                            child: SpinKitDoubleBounce(
                              color: Colors.blue,
                            ),
                          )
                        : widget._order.status == "لغو شده"
                            ? Container(
                                height: 20,
                                width: 20,
                                child: Icon(
                                  Icons.circle,
                                  color: Colors.red,
                                  size: 16,
                                ))
                            : Container(
                                height: 20,
                                width: 20,
                                child: Icon(
                                  Icons.check_box,
                                  color: Colors.green,
                                  size: 24,
                                )),
                    SizedBox(
                      width: 6,
                    ),
                    Text(widget._order.status),
                  ],
                ),
                Text(
                  widget._order.type,
                  style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                ),
                Container(
                  padding: EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Theme.of(context).accentColor.withOpacity(0.4),
                    borderRadius: BorderRadius.all(
                      Radius.circular(10),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("قیمت : "),
                      Text(" تومان 000 ${widget._order.price} ~  ")
                    ],
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("نحوه پرداخت : "),
                    Text("${widget._order.payType}")
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [Text("تاریخ ارسال :  "), Text(widget._order.date)],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("آدرس : "),
                    FutureBuilder<Map<String, dynamic>>(
                        future: getAddress(
                            long: widget._order.location.longitude,
                            lat: widget._order.location.latitude),
                        builder: (context, snapshot) =>
                            snapshot.connectionState == ConnectionState.waiting
                                ? CupertinoActivityIndicator()
                                : Text(snapshot.data!["postal_address"])),
                  ],
                ),
                IgnorePointer(
                  child: Container(
                    height: 200,
                    width: ResponsiveApp().mq.size.width,
                    child: FlutterMap(
                      mapController: controller,
                      options: MapOptions(
                          center: LatLng(widget._order.location.latitude!,
                              widget._order.location.longitude!)),
                      layers: [
                        TileLayerOptions(
                            urlTemplate:
                                'https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png',
                            subdomains: ['a', 'b', 'c']),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
