import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
          () {
        controller.count.value;
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Color(0xff4aafe3),
            title: const Text(
              'Generate Quotes',
              style:
              TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
            ),
            centerTitle: true,
          ),
          body: ModalProgressHUD(inAsyncCall: controller.isLoading.value,
            child: controller.quotes.isEmpty || controller.quotes.length < 1
                ? Center(child: Text('Data is loading now', style: TextStyle(fontSize: 20.px),),)
                : Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        controller.quotes[0]['quote'],
                        style: TextStyle(fontSize: 20.px),
                        textAlign: TextAlign.justify,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            '-${controller.quotes[0]['author']}',
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 20.px),
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 7.h,
                      ),
                      SizedBox(
                        height: 8.h,
                        width: 50.w,
                        child: ElevatedButton(

                          onPressed: () {
                            controller.fetchQuotes();
                          },
                          style: ElevatedButton.styleFrom(elevation: 10,
                              backgroundColor: Color(0xff4aafe3),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12))),
                          child: Text(
                            'Refresh Quote',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 20,
                                color: Colors.white),
                          ),
                        ),
                      )
                    ],
                  ),
                )),
          ),
        );
      },
    );
  }
}
