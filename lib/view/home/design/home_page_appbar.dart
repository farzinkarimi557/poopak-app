import 'package:flutter/material.dart';
import 'package:flutter_inner_drawer/inner_drawer.dart';
import 'package:persian_datetime_picker/persian_datetime_picker.dart';
import 'package:poopak_app/helpers/format_date.dart';
import 'package:poopak_app/view_model/city_vmodel.dart';
import 'package:provider/provider.dart';
import '../home_scroll_controller_and_drawer_key.dart';

class HomePageAppBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cityVModel = Provider.of<CityVModel>(context, listen: false);
    return SliverAppBar(
      pinned: false,
      collapsedHeight: 200,
      toolbarHeight: 50,
      leading: IconButton(
        icon: Icon(
          Icons.menu,
          color: Theme.of(context).colorScheme.surface,
        ),
        onPressed: () {
          HomeScrollAndDrawerKey.innerDrawerKey.currentState!
              .open(direction: InnerDrawerDirection.end);
        },
      ),
      actions: [
        IconButton(
          color: Theme.of(context).colorScheme.surface,
          icon: Icon(Icons.search),
          onPressed: () async {},
        )
      ],
      centerTitle: true,
      title: ElevatedButton(
        onPressed: () {},
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.keyboard_arrow_down),
            Text("tehran"),
          ],
        ),
        style: ButtonStyle(
            backgroundColor: MaterialStateProperty.all(Colors.transparent),
            elevation: MaterialStateProperty.all(0),
            foregroundColor: MaterialStateProperty.all(
                Theme.of(context).colorScheme.surface)),
      ),
      shadowColor: Colors.transparent,
      backgroundColor: Colors.transparent,
    );
  }
}
