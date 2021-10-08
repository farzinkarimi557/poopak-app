import 'package:flutter/material.dart';

class InboxPage extends StatelessWidget {
  InboxPage(this.massages);

  final List<String> massages;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("پیام ها"),
      ),
      body: ListView.builder(
        shrinkWrap: true,
        itemBuilder: (context, index) => Card(
          elevation: 5,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
          child: ListTile(
            title: Text(massages[index]),
          ),
        ),
      ),
    );
  }
}
