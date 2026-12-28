/*
 Mohamed Ebrahim | mohamed7ebrahim7@gmail.com | 28/12/2026 7:56 AM
 ==================================================================
*/
import 'package:flutter/material.dart';
import 'package:get/get.dart';



class Controller extends GetxController {
  var count = 0.obs;

  void increment() => count++;
}


void main() => runApp(GetMaterialApp(home: Home()));

class Home extends StatelessWidget {
  Home({super.key});

  final Controller controller = Get.put(Controller());

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text("counter")),
    body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Obx(() => Text("${controller.count}")),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => Get.to(() =>  Screen1()),
            child: const Text("Go to Screen 1"),
          ),
        ],
      ),
    ),
    floatingActionButton: FloatingActionButton(
      onPressed: controller.increment,
      child: const Icon(Icons.add),
    ),
  );
}

class Screen1 extends StatelessWidget {
   Screen1({super.key});
  final Controller controller = Get.find();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: const Text("Screen 1")),
      body: Center(
        child: Obx(() => Text("Count in Screen 1: ${controller.count}")),
      ),
    );
  }
}
