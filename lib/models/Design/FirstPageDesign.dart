import 'package:flutter/material.dart';
import 'file:///I:/pflutter/poopak_app/lib/providers/FirstPageOffsetProvider.dart';
import 'package:poopak_app/helpers/ScreenSize.dart';
import 'package:poopak_app/helpers/pathRender.dart';
import 'package:provider/provider.dart';



//class FirstPageBackGround extends StatelessWidget {
//  @override
//  Widget build(BuildContext context) {
//    return Container(
//      decoration: BoxDecoration(
//        gradient: LinearGradient(
//          colors: [Color(0xff38308a), Colors.transparent],
//          begin: Alignment.topCenter,
//          end: Alignment.bottomCenter,
//        ),
//      ),
//    );
//  }
//}
//
//class FirstPageImage1 extends StatelessWidget {
//  FirstPageImage1();
//
//  @override
//  Widget build(BuildContext context) {
//    print('first page design');
//    return Consumer<PageOffsetAndDrawerNotifier>(
//
//      builder:(context,notifier,child)=> Positioned(
//        top:notifier.offset>0?-notifier.offset*0.5:-notifier.offset*0.2,
//
//        child: Transform.scale(
//          scale: notifier.offset>=0?1:1+(-notifier.offset/900),
//          child: child,
//        ),
//      ),
//      child:  Container(
//          width: ScreenSize.width,
//          padding: EdgeInsets.only(top: 50),
//          alignment: Alignment.topCenter,
//          child:  Image.asset(
//            'assets/images/FirstPageCleanMan.png',
//            width: ScreenSize.width * 0.75,
//          )),
//    );
//  }
//}
//
//class FirstPageTopLeftVector extends StatelessWidget {
//  @override
//  Widget build(BuildContext context) {
//    return Consumer<PageOffsetAndDrawerNotifier>(
//      builder:(context,notifier,child)=> Positioned(
//        top: notifier.offset>0?-notifier.offset*0.2:0,
//        width: 200,
//        height: 200,
//        child: child
//      ),
//      child: ClipPath(
////top left vector
//        clipper: PathClipper(paths[0]),
//        child: Container(
//          color: paths[0][2],
//        ),
//      ),
//    );
//  }
//}



