import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../common/image_constants.dart';
import '../controllers/splash_screen_controller.dart';

class SplashScreenView extends GetView<SplashScreenController> {
  const SplashScreenView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () {
        controller.count.value;
        return Scaffold(
          body: Center(
            child: TweenAnimationBuilder(
              curve: Curves.easeInOut,
              tween: Tween(begin: 20.w, end: 70.w),
              duration: Duration(seconds: 2),
              builder: (context, value, child) {
                return Image.asset(
                  ImageConstants.logo,
                  width: value,
                );
              },
            ),
          ),
        );
      },
    );
  }
}
