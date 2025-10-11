import 'package:flutter/painting.dart';
import 'package:myapp6/core/utils/colors.dart';

TextStyle getTitleTextStyle(double? size, Color? color, FontWeight? fontwight) {
  return TextStyle(
    fontSize: size ?? 30,
    color: color ?? AppColor.primaryColor,
    fontWeight: fontwight ?? FontWeight.bold,
  );
}

TextStyle getSmallTextStyle(double? size, Color? color, FontWeight? fontwight) {
  return TextStyle(
    fontSize: size ?? 16,
    color: color ?? AppColor.grayColor,
    fontWeight: fontwight ?? FontWeight.normal,
  );
}

TextStyle getBodyTextStyle(double? size, Color? color, FontWeight? fontwight) {
  return TextStyle(
    fontSize: size ?? 24,
    color: color ?? AppColor.grayColor,
    fontWeight: fontwight ?? FontWeight.bold,
  );
}
