import 'package:flutter/material.dart';
import 'package:myapp6/core/utils/TextStyle.dart';
import 'package:myapp6/core/utils/colors.dart';

class CustomButton extends StatelessWidget {
  final double width;
  final double height;
  final Color? bgColor;
  final Color? textColor;
  final String text;
  final Function() onpressed;
  const CustomButton({
    super.key,
    this.width = 250,
    this.height = 50,
    this.bgColor,
    this.textColor,
    required this.text,
    required this.onpressed,
  });
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      width: width,
      child: ElevatedButton(
        onPressed: onpressed,
        child: Text(
          text,
          style: getTitleTextStyle(
            15,
            textColor ?? AppColor.WhiteColor,
            FontWeight.bold,
          ),
        ),

        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor ?? AppColor.primaryColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}
