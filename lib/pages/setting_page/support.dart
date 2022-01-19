import 'package:auto_route/annotations.dart';
import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:poopak_app/routes/setting_route.gr.dart';

class SupportPage extends StatelessWidget {
  SupportPage(this.options, this.title);

  final List<dynamic> options;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
      ),
      body: ListView.builder(
        itemCount: options.length,
        shrinkWrap: true,
        itemBuilder: (context, index) => Card(
          elevation: 5,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(5)),
          child: ListTile(
            onTap: () {
              if(options[index]["options"]!=null)
              AutoRouter.of(context).push(SupportPageRoute(
                  options: options[index]["options"],
                  title: options[index]["name"]));
            },
            title: Text(options[index]["name"]),
          ),
        ),
      ),
    );
  }
}
