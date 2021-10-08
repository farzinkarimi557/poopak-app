import 'package:flutter/material.dart';

class SupportPage extends StatelessWidget {
  SupportPage(this.options);
  final List<dynamic> options;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("پشتیبانی"),
      ),
      body: ListView.builder(
        shrinkWrap: true,
        itemBuilder: (context, index) => Card(
          elevation: 5,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
          child: ListTile(
            title: Text(options[index]),
          ),
        ),
      ),
    );  }
}
