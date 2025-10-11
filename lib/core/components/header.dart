import 'dart:io';
import 'package:flutter/material.dart';
import 'package:myapp6/core/utils/TextStyle.dart';
import 'package:myapp6/core/utils/colors.dart';

class header extends StatelessWidget {
  const header({super.key, required this.title,required this.text, required this.customWidget});

  final String title;
  final String text;

  final Widget customWidget;

  @override
  Widget build(BuildContext context) {
    return Row(
      //  mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: getSmallTextStyle(
                20,
                AppColor.primaryColor,
                FontWeight.w600,
              ),
            ),
            Text(
              text,
              style: getSmallTextStyle(
                20,
                AppColor.primaryColor,
                FontWeight.w600,
              ),
            ),
          ],
        ),
        Spacer(),
        customWidget,
      ],
    );
  }
}
