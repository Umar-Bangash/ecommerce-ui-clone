import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:stylish/Authentication/login_page.dart';
import 'package:stylish/Pages/home_page.dart';
import 'package:stylish/components/board_comp.dart';

class BoardPages extends StatefulWidget {
  const BoardPages({super.key});

  @override
  State<BoardPages> createState() => _BoardPagesState();
}

class _BoardPagesState extends State<BoardPages> {
  final _pageControler = PageController();
  int _currentPage = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startAutoNextPageTimer();
  }

  // Function: that will auto change next page after 3 seconds.
  void _startAutoNextPageTimer() {
    _timer = Timer.periodic(const Duration(seconds: 4), (timer) {
      if (_currentPage < 2) {
        setState(() {
          _currentPage++;
        });
        _pageControler.animateToPage(
          _currentPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      } else {
        _timer?.cancel(); // Stop the timer once on the last page
        Get.to(() => const LoginPage());
      }
    });
  }

  // Function for next button to navigate to the next page.
  void nextPage() {
    if (_currentPage < 2) {
      setState(() {
        _currentPage++;
      });
      _pageControler.animateToPage(
        _currentPage,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    } else {
      Get.to(() => const HomePage());
    }
  }

  @override
  void dispose() {
    _pageControler.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
            padding: const EdgeInsets.only(left: 15.0),
            child: Row(
              children: [
                Text(
                  '${_currentPage + 1}',
                  style: GoogleFonts.montserrat(
                      fontSize: 18,
                      color: const Color(0xff000000),
                      fontWeight: FontWeight.bold),
                ),
                Text(
                  '/3',
                  style: GoogleFonts.montserrat(
                      fontSize: 18,
                      color: const Color(0xffa0a0a1),
                      fontWeight: FontWeight.bold),
                ),
              ],
            )),
        actions: [
          TextButton(
              onPressed: () => Get.to(const HomePage()),
              child: Text(
                'skip',
                style: GoogleFonts.montserrat(
                    fontSize: 18,
                    color: const Color(0xff000000),
                    fontWeight: FontWeight.bold),
              ))
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: PageView(
              scrollDirection: Axis.horizontal,
              controller: _pageControler,
              onPageChanged: (value) => setState(() {
                _currentPage = value;
              }),
              children: const [
                BoardComponent(
                  imagePath: 'lib/images/board1.png',
                  titleName: 'Choose Product',
                  paragraphText:
                      'Amet minim mollit non deserunt ullamco est\n sit aliqua dolor do amet sint. Velit officia\n consequat duis enim velit mollit.',
                ),
                BoardComponent(
                  imagePath: 'lib/images/board2.png',
                  titleName: 'Make Payment',
                  paragraphText:
                      'Amet minim mollit non deserunt ullamco est\n sit aliqua dolor do amet sint. Velit officia\n consequat duis enim velit mollit.',
                ),
                BoardComponent(
                  imagePath: 'lib/images/board3.png',
                  titleName: 'Get Your Order',
                  paragraphText:
                      'Amet minim mollit non deserunt ullamco est\n sit aliqua dolor do amet sint. Velit officia\n consequat duis enim velit mollit.',
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const SizedBox(
                    width: 160,
                  ),
                  SmoothPageIndicator(
                    controller: _pageControler,
                    count: 3,
                    effect: ExpandingDotsEffect(
                        dotColor: Colors.grey.shade400,
                        activeDotColor: const Color.fromARGB(255, 193, 76, 96),
                        dotHeight: 10,
                        dotWidth: 10),
                  ),
                  const Spacer(),
                  TextButton(
                      onPressed: nextPage,
                      child: Text(
                        'Next',
                        style: GoogleFonts.montserrat(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xfff83758)),
                      ))
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
