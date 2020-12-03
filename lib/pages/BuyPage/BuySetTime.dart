import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';

class BuyPage extends StatefulWidget {
  @override
  _BuyPageState createState() => _BuyPageState();
}

class _BuyPageState extends State<BuyPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          Align(
            alignment: Alignment.centerRight,
            child: IconButton(
                icon: Icon(EvaIcons.arrowForward),
                onPressed: () => Navigator.of(context).pop()),
          )
        ],
      ),
      body: Directionality(textDirection: null, child: null),
    );
  }
}
