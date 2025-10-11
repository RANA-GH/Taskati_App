import 'package:flutter/material.dart';

PushTo(BuildContext context ,Widget newScreen ){

Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => newScreen),
      );

}
PushWithReplacment(BuildContext context ,Widget newScreen ){

Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => newScreen),
      );

}