import 'package:flutter/material.dart';
import 'package:poopak_app/models/Design/FirstPageDesign.dart';
import 'package:poopak_app/models/ScrollControllers.dart';
import 'package:poopak_app/models/appbar.dart';

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    print('home page build called');
    return Stack(
      children: [
        FirstPageBackGround(),
        FirstPageImage1(),
        FirstPageTopLeftVector(),
        CustomScrollView(
          controller: Scrolls.scrollControllerHomePage,
          physics:
              AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
          slivers: [
            SliverPersistentHeader(
              delegate: CustomAppbar(
                  maxExtent: 270,
                  minExtent: 100,
                  innerDrawerKey: Scrolls.innerDrawerKey),
            ),
            SliverToBoxAdapter(
              child: Container(
                height: 800,
                decoration: BoxDecoration(
                  boxShadow: [
                    BoxShadow(
                        blurRadius: 5, color: Colors.blueGrey, spreadRadius: 2)
                  ],
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                      topRight: Radius.circular(35),
                      topLeft: Radius.circular(35)),
                ),
              ),
            )
          ],
        )
      ],
    );
  }
}
