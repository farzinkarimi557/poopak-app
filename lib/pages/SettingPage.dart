import 'dart:convert';

import 'package:auto_route/auto_route.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:poopak_app/routes/setting_route.gr.dart';
import 'package:poopak_app/services/AuthProvider.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;

class SettingPage extends StatelessWidget {
  final settingRoute = SettingRoute();

  @override
  Widget build(BuildContext context) {
    final value = Provider.of<UserServices>(context, listen: false);
    return MaterialApp.router(
      routerDelegate: settingRoute.delegate(),
      routeInformationParser: settingRoute.defaultRouteParser(),
      builder: (context, _) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
        child: FutureBuilder<List<Widget>>(
          future: getSettingList(context),
          builder: (context, snapshot) =>
              snapshot.connectionState == ConnectionState.done
                  ? ListView(
                      children: [
                        ListTile(
                          leading: Icon(
                            Icons.person_outline_rounded,
                            size: 48,
                          ),
                          subtitle: Text("نمایش اطلاعات کاربری"),
                          trailing: Icon(Icons.chevron_right),
                          title: value.isAuthenticated
                              ? Text(
                                  value.user!.name,
                                  style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold),
                                )
                              : Text("لطفا وارد شوید"),
                        ),
                        SizedBox(
                          height: 16,
                        ),
                        ...snapshot.data??[Container()]
                      ],
                    )
                  : Center(
                      child: CircularProgressIndicator(),
                    ),
        ),
      ),
    );
  }
}

Future<List<Widget>> getSettingList(BuildContext context) async {
  http.Response response;
  try {
    response = await http.get(
        Uri.parse(
          "https://api.json-generator.com/templates/10hUrKSEls9S/data",
        ),
        headers: {
          "Authorization": "Bearer 71f3ii0o09eshcs49425vr8jpiz4wdlupqj9yls8"
        }).timeout(Duration(seconds: 10));
  } catch (e) {
    return [];
  }
  final data = jsonDecode(response.body) as List<dynamic>;
  List<Widget> widgets;
  widgets = data.map((e) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Card(
        elevation: 15,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        child: ListTile(
          onTap: () {
            context.router.push(RulesPageRoute(rules: "jfdshkjshdjkfalf"));
          },
          title: Text(e[0].toString()),
          leading: Icon(IconData(e[1], fontFamily: 'MaterialIcons')),
          trailing: Icon(Icons.chevron_right),
        ),
      ),
    );
  }).toList();
  return widgets;
}
