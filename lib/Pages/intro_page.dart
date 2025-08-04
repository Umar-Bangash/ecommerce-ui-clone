import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stylish/board_pages/board_pages.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  @override
  void initState() {
    Timer(const Duration(seconds: 3), () {
      Get.to(() => const BoardPages());
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'lib/images/stylish.png',
              height: MediaQuery.of(context).size.height * 0.1,
            ),
            const SizedBox(
              width: 8,
            ),
            Text(
              'Stylish',
              style: GoogleFonts.libreCaslonText(
                  fontSize: 40,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xffF83758)),
            )
          ],
        ),
      ),
    );
  }
}
