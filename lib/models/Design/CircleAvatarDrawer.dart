import 'package:flutter/material.dart';
import 'package:poopak_app/models/CustomShowDialog.dart';
import 'package:poopak_app/models/Scaffolds.dart';
import 'package:poopak_app/services/AuthProvider.dart';
import 'package:provider/provider.dart';


class AuthedDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    var user = Provider.of<UserServices>(context, listen: false);
    return Container(
      width: double.maxFinite,
      height: 80,
      child: Directionality(
          textDirection: TextDirection.rtl,
          child: ListTile(
            onTap: (){},
            subtitle: Text(user.user.mobile),
            title: Text(user.user.name),
            leading: CircleAvatar(
              radius: 20,
              backgroundColor: Colors.purple,
            ),
          )),
    );
  }
}

class AuthDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      height: 80,
      child: Directionality(
          textDirection: TextDirection.rtl,
          child: ListTile(
            onTap: ()async{
                      await customAlartDialog(context,ScaffoldKeys.homePageScaffoldKey);

            },
            subtitle: Text('لطفا وارد شوید'),
            title: Text('خوش امدید!'),
            leading: CircleAvatar(
              radius: 20,
              backgroundColor: Colors.purple,
            ),
          )),
    );
  }
}