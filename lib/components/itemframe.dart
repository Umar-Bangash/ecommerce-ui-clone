import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ItemFrame extends StatelessWidget {
  final String imagePath;
  final String titleText;
  final String descriptionText;
  final int itemPrice;
  final String ratingStar;
  final int ratingPoints;
  const ItemFrame(
      {required this.imagePath,
      required this.titleText,
      required this.descriptionText,
      required this.itemPrice,
      required this.ratingStar,
      required this.ratingPoints,
      super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: const Color(0xffFFFFFF),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(imagePath),
          const SizedBox(
            height: 8,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10.0),
            child: Text(
              titleText,
              style: GoogleFonts.montserrat(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xff000000)),
            ),
          ),
          const SizedBox(
            height: 8,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              descriptionText,
              style: GoogleFonts.montserrat(
                  fontSize: 10,
                  fontWeight: FontWeight.w500,
                  color: const Color(0xff000000)),
            ),
          ),
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 10.0, vertical: 7.0),
            child: Text(
              '₹${itemPrice.toString()}',
              style: GoogleFonts.montserrat(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: const Color(0xff000000)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 10.0,
            ),
            child: Row(
              children: [
                for (int i = 0; i < 5; i++)
                  const Icon(
                    Icons.star,
                    size: 18,
                    color: Color(0xff848088),
                  ),
                const SizedBox(
                  width: 8,
                ),
                Text(
                  ratingPoints.toString(),
                  style: GoogleFonts.montserrat(
                      fontSize: 10, color: const Color(0xffBBBBBB)),
                ),
                const SizedBox(
                  height: 8,
                )
              ],
            ),
          ),
          const SizedBox(
            height: 8,
          )
        ],
      ),
    );
  }
}
