import 'package:flutter/material.dart';

class RulesPage extends StatelessWidget {
  RulesPage( this.rules);

  final String rules;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("قوانین و مقررات"),
      ),
      body: SingleChildScrollView(
        child: Text(rules),
      ),
    );
  }
}
