import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class BoardComponent extends StatelessWidget {
  final String imagePath;

  final String titleName;
  final String paragraphText;

  const BoardComponent(
      {required this.imagePath,
      required this.titleName,
      required this.paragraphText,
      super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(imagePath),
        const SizedBox(
          height: 20,
        ),
        Text(
          titleName,
          textAlign: TextAlign.center,
          style: GoogleFonts.montserrat(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: const Color(0xff000000)),
        ),
        const SizedBox(
          height: 20,
        ),
        Text(
          paragraphText,
          textAlign: TextAlign.center,
          style: GoogleFonts.montserrat(
              color: const Color(0xffa8a8a9),
              fontSize: 14,
              fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
