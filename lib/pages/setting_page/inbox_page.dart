import 'package:auto_route/annotations.dart';
import 'package:flutter/material.dart';

class InboxPage extends StatelessWidget {
  const InboxPage(
      {Key? key, required this.massages})
      : super(key: key);
  final List<String> massages;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      home: Scaffold(
        appBar: AppBar(
          title: Text("پیام ها"),
        ),
        body: ListView.builder(
          itemCount: massages.length,
          shrinkWrap: true,
          itemBuilder: (context, index) => Card(
            elevation: 5,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
            child: ListTile(

              title: Text(massages[index]),
            ),
          ),
        ),
      ),
    );
  }
}
