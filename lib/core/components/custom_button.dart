import 'package:flutter/material.dart';
import 'package:myapp6/core/utils/TextStyle.dart';
import 'package:myapp6/core/utils/colors.dart';

class CustomButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      width: 250,
      child: ElevatedButton(
        onPressed: () {},
        child: Text(
          "Upload Photo",
          style: getTitleTextStyle(15, AppColor.WhiteColor, FontWeight.bold),
        ),

        style: ElevatedButton.styleFrom(
          backgroundColor: AppColor.primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}
