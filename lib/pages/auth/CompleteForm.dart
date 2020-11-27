import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:lite_rolling_switch/lite_rolling_switch.dart';
import 'package:persian_datetime_picker/persian_datetime_picker.dart';

class CompleteForm extends StatefulWidget {
  @override
  _CompleteFormState createState() => _CompleteFormState();
}

class _CompleteFormState extends State<CompleteForm> {
  FocusNode focusNodeEmail=FocusNode();
  
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      height: double.maxFinite,
      color: Colors.white,
      child: Form(
        child: SingleChildScrollView(
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: Column(
              children: [
                ListTile(leading: Icon(Icons.person),title: TextFormField(focusNode: focusNodeEmail,),),
                ListTile(leading: Icon(Icons.email),title: TextFormField(),),
                LiteRollingSwitch(
                  value: true,
                  textOn: 'مرد',
                  textOff: 'زن',

                  colorOn: Colors.deepOrange,
                  colorOff: Colors.blueGrey,
                  iconOn: FontAwesomeIcons.venus,
                  iconOff: FontAwesomeIcons.mars,

                  onChanged: (bool state) {
                    print('turned ${(state) ? 'on' : 'off'}');
                  },
                ),                //birthday
                //gender
              ],
            ),
          ),
        ),
      ),
    );
  }
}
