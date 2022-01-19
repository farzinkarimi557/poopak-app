import 'dart:convert';
import 'dart:math';
import 'package:poopak_app/pages/setting_page/setting_provider.dart';
import 'package:rive/rive.dart';
import 'package:styled_widget/styled_widget.dart';
import 'package:auto_route/auto_route.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:poopak_app/routes/setting_route.gr.dart';
import 'package:poopak_app/services/AuthProvider.dart';
import 'package:provider/provider.dart';
import 'package:http/http.dart' as http;

class SettingPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final value = Provider.of<UserServices>(context, listen: false);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
      child: FutureBuilder<List<SettingsItemModel>>(
        future: getSettingList(context),
        builder: (_, snapshot) =>
           ! (snapshot.connectionState == ConnectionState.waiting)
                ? snapshot.hasData
                    ? <Widget>[
                        UserCard(),
                        ActionsRow(),
                        Settings(snapshot.data!),
                      ]
                        .toColumn()
                        .padding(vertical: 30, horizontal: 20)
                        .constrained(
                            minHeight:
                                MediaQuery.of(context).size.height - (2 * 30))
                        .scrollable()
                        .backgroundColor(Colors.white)
                    : Container()
                : Center(
              child: RiveAnimation.asset('assets/rive/loading2.riv',fit: BoxFit.fill,),
            ),
      ),
    );
  }

  Future<List<SettingsItemModel>> getSettingList(BuildContext context) async {
    final _random = Random();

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
    List<SettingsItemModel> widgets;
    widgets = data.map((e) {
      return SettingsItemModel(
        color: Colors.primaries[_random.nextInt(Colors.primaries.length)]
            [_random.nextInt(9) * 100]!,
        description: e[0].toString(),
        icon: IconData(e[1], fontFamily: 'MaterialIcons'),
        title: e[0].toString(),
        onTap: () {
          switch (e[2]) {
            case "inbox":
              context.router
                  .push(InboxPageRoute(massages: List<String>.from(e[3])));
              break;
            case "rules":
              context.router.push(RulesPageRoute(rules: e[3].toString()));
              break;
            case "support":
              context.router.push(
                SupportPageRoute(
                  title: e[0].toString(),
                  options: [e[3]],
                ),
              );
              break;
            case "takhfif":
              context.router.push(TakhfifPageRoute(
                  gifts: List<String>.from(e[3]),
                  offs: List<String>.from(e[4])));
          }
        },
      );
//      return Padding(
//        padding: const EdgeInsets.symmetric(vertical: 8),
//        child: Card(
//          elevation: 15,
//          shape:
//              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
//          child: ListTile(
//            onTap: () {
//              switch (e[2]) {
//                case "inbox":
//                  context.router
//                      .push(InboxPageRoute(massages: List<String>.from(e[3])));
//                  break;
//                case "rules":
//                  context.router.push(RulesPageRoute(rules: e[3].toString()));
//                  break;
//                case "support":
//                  context.router.push(
//                    SupportPageRoute(
//                      title: e[0].toString(),
//                      options: [e[3]],
//                    ),
//                  );
//                  break;
//                case "takhfif":
//                  context.router.push(TakhfifPageRoute(
//                      gifts: List<String>.from(e[3]),
//                      offs: List<String>.from(e[4])));
//              }
//            },
//            title: Text(e[0].toString()),
//            leading: Icon(IconData(e[1], fontFamily: 'MaterialIcons')),
//            trailing: Icon(Icons.chevron_right),
//          ),
//        ),
//      );
    }).toList();
    return widgets;
  }
}

class UserCard extends StatelessWidget {
  Widget _buildUserRow() {
    return <Widget>[
      const Icon(Icons.account_circle)
          .decorated(
            color: Colors.white,
            borderRadius: BorderRadius.circular(30),
          )
          .constrained(height: 50, width: 50)
          .padding(left: 16),
      <Widget>[
        const Text(
          'لطفا وارد شوید',
          style: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ).padding(bottom: 5),
        Text(
          'نمایش اطلاعات کاربری',
          style: TextStyle(
            color: Colors.white.withOpacity(0.6),
            fontSize: 12,
          ),
        ),
      ].toColumn(crossAxisAlignment: CrossAxisAlignment.start),
    ].toRow();
  }

  Widget _buildUserStatsItem(String value, String text) => <Widget>[
        Text(value).fontSize(20).textColor(Colors.white).padding(bottom: 5),
        Text(text).textColor(Colors.white.withOpacity(0.6)).fontSize(12),
      ].toColumn();

  @override
  Widget build(BuildContext context) {
    return _buildUserRow()
        .padding(horizontal: 20, vertical: 10)
        .decorated(
            color: Theme.of(context).primaryColor,
            borderRadius: BorderRadius.circular(20))
        .elevation(
          5,
          shadowColor: Color(0xff3977ff),
          borderRadius: BorderRadius.circular(20),
        )
        .alignment(Alignment.center);
  }
}

class ActionsRow extends StatelessWidget {
  Widget _buildActionItem(String name, IconData icon) {
    final Widget actionIcon = Icon(icon, size: 20, color: Color(0xFF42526F))
        .alignment(Alignment.center)
        .ripple()
        .constrained(width: 50, height: 50)
        .backgroundColor(Color(0xfff6f5f8))
        .clipOval()
        .padding(bottom: 5);

    final Widget actionText = Text(
      name,
      style: TextStyle(
        color: Colors.black.withOpacity(0.8),
        fontSize: 12,
      ),
    );

    return <Widget>[
      actionIcon,
      actionText,
    ].toColumn().padding(vertical: 20);
  }

  @override
  Widget build(BuildContext context) => <Widget>[
        _buildActionItem('پرداختی ها', Icons.attach_money),
        _buildActionItem('پشتیبانی', Icons.headset_mic),
        _buildActionItem('پیام ها', Icons.message),
        _buildActionItem('اطلاعیه ها', Icons.room_service),
      ].toRow(mainAxisAlignment: MainAxisAlignment.spaceAround);
}

class SettingsItemModel {
  final IconData icon;
  final Color color;
  final String title;
  final String description;
  final Function() onTap;

  const SettingsItemModel(
      {required this.color,
      required this.description,
      required this.icon,
      required this.title,
      required this.onTap});
}

class Settings extends StatelessWidget {
  final List<SettingsItemModel> settingItems;

  Settings(this.settingItems);

  @override
  Widget build(BuildContext context) => ChangeNotifierProvider(
        create: (context) => SettingProvider(),
        child: settingItems
            .map(
              (settingsItem) => SettingsItem(
                icon: settingsItem.icon,
                iconBgColor: settingsItem.color,
                title: settingsItem.title,
                description: settingsItem.description,
                onTap: settingsItem.onTap,
              ),
            )
            .toList()
            .toColumn(),
      );
}

class SettingsItem extends StatefulWidget {
  SettingsItem(
      {required this.icon,
      required this.iconBgColor,
      required this.title,
      required this.description,
      required this.onTap});

  final IconData icon;
  final Color iconBgColor;
  final String title;
  final String description;
  final Function() onTap;

  @override
  _SettingsItemState createState() => _SettingsItemState();
}

class _SettingsItemState extends State<SettingsItem> {
  @override
  Widget build(BuildContext context) {
    final Widget icon = Icon(widget.icon, size: 20, color: Colors.white)
        .padding(all: 12)
        .decorated(
          color: widget.iconBgColor,
          borderRadius: BorderRadius.circular(30),
        )
        .padding(left: 15, right: 10);

    final Widget title = Text(
      widget.title,
      style: TextStyle(
        fontWeight: FontWeight.bold,
        color: Colors.black87,
        fontSize: 16,
      ),
    ).padding(bottom: 5);

    final Widget description = Text(
      widget.description,
    ).textStyle(
      const TextStyle(
        color: Colors.black26,
        fontWeight: FontWeight.bold,
        fontSize: 12,
      ),
    );

    return Consumer<SettingProvider>(
      child: <Widget>[
        icon,
        <Widget>[
          title,
          description,
        ].toColumn(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
        ).fittedBox(),
      ]
          .toRow()
          .alignment(Alignment.center)
          .borderRadius(all: 15)
          .ripple()
          .backgroundColor(Colors.white, animate: true)
          .clipRRect(all: 25) // clip ripple
          .borderRadius(all: 25, animate: true),
      builder: (_, sProvider, child) {
        final bool = sProvider.pressedItem == widget.title;

        return child!
            .elevation(
              bool ? 0 : 20,
              borderRadius: BorderRadius.circular(25),
              shadowColor: Color(0x30000000),
            ) // shadow borderRadius
            .constrained(height: 80)
            .padding(vertical: 12) // margin
            .gestures(
              onTap: () async {
                sProvider.pressedItem = widget.title;
                await Future.delayed(Duration(milliseconds: 200));
                sProvider.pressedItem = null;
                widget.onTap.call();
              },
            )
            .scale(all: bool ? 0.95 : 1.0, animate: true)
            .animate(Duration(milliseconds: 100), Curves.easeOut);
      },
    );
  }
}
