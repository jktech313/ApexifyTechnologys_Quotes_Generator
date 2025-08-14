import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class HomeController extends GetxController {
  //TODO: Implement HomeController

  final count = 0.obs;

  var quotes = [].obs;
  RxBool isLoading = false.obs;

  @override
  void onInit()  {
    super.onInit();
     fetchQuotes();

  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void increment() => count.value++;

  Future<void> fetchQuotes() async {
    isLoading.value = true;
    final uri = 'https://api.api-ninjas.com/v1/quotes';
    final url = Uri.parse(uri);
    final response = await http.get(url,
        headers: {'X-Api-Key': 'KwRHeilxD7bDSvG7HnN74A==v8yp43LEjl7ddOLK'});
    if(response.statusCode == 200){
      final data = jsonDecode(response.body);
      print('Response is successfull. ${data}');
      quotes.value = data;
      print('Here is the quotes ${quotes}');
      isLoading.value = false;
    }
    else {print('error ${response.statusCode}');
    Get.snackbar('Error', '${response.statusCode}');}
    isLoading.value = false;
  }
}
