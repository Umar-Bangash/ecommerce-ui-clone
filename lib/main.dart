import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:stylish/Pages/intro_page.dart';

void main() {
  runApp(const Stylish());
}

class Stylish extends StatelessWidget {
  const Stylish({super.key});

  @override
  Widget build(BuildContext context) {
    // With GetX State Management ... !!
    return const GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: IntroPage(),
    );
  }
}
