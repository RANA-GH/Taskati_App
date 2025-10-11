import 'package:flutter/material.dart';
import 'package:myapp6/core/utils/TextStyle.dart';
import 'package:myapp6/core/utils/colors.dart';
import 'package:myapp6/core/functions/navigations.dart';
import 'package:myapp6/features/upload/upload_screen.dart';
import 'package:lottie/lottie.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 5), () {
      PushWithReplacment(context, UploadScreen());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Lottie.asset('./assets/image/logo.json'),
            Text(
              ' Taskati',
              style: getTitleTextStyle(
                30,
                AppColor.primaryColor,
                FontWeight.bold,
              ),
            ),
            Text(
              "It's Time To Get Organized",
              style: getTitleTextStyle(18, AppColor.grayColor, FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
