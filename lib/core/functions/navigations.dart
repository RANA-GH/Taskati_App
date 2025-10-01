import 'package:flutter/material.dart';
import 'package:myapp6/features/upload/upload_screen.dart';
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