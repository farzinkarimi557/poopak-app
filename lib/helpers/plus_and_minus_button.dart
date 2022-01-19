import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';

Widget plusAndMinusButton(BuildContext context) {
  return Container(
    child: Row(
      children: [
        IconButton(
          icon: Icon(EvaIcons.minusCircleOutline,color: Colors.grey,size: 32,),

          onPressed: () {},

        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal:8.0),
          child: Text("2"),
        ),
        IconButton(
          onPressed: () {},
          icon: Icon(EvaIcons.plusCircle,color: Colors.deepPurple,size: 32),

        )

      ],
    ),

    decoration: BoxDecoration(
        borderRadius: BorderRadius.all(
          Radius.circular(50),
        ),
        border: Border.all(color: Colors.grey.shade600)),
  );
}
