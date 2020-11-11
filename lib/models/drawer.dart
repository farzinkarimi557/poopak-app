import 'package:flutter/material.dart';
import 'package:flutter_inner_drawer/inner_drawer.dart';
import 'package:provider/provider.dart';

class CustomDrawer extends StatelessWidget {
  CustomDrawer({this.scaffold, this.innerDrawerKey});

  Scaffold scaffold;
  GlobalKey<InnerDrawerState> innerDrawerKey;

  @override
  Widget build(BuildContext context) {
    return InnerDrawer(
      key: innerDrawerKey,
      backgroundDecoration: BoxDecoration(
        color: Colors.white,
      ),
      colorTransitionScaffold: Colors.transparent,
      colorTransitionChild: Colors.grey[200],
      boxShadow: [
        BoxShadow(color: Colors.grey[400], offset: Offset(1, 5), blurRadius: 10)
      ],
      scale: IDOffset.horizontal(0.95),
      rightChild: Container(),
      onTapClose: true,
      borderRadius: 35,
      scaffold: scaffold,
    );
  }
}
