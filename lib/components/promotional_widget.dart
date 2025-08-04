import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PromotionalWidget extends StatelessWidget {
  final String titleText;
  final String subTitle;
  final IconData? iconName;
  final Color color;
  const PromotionalWidget(
      {required this.titleText,
      required this.subTitle,
      this.iconName,
      required this.color,
      super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(12),
        ),
        child: ListTile(
          title: Text(
            titleText,
            style: GoogleFonts.montserrat(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: const Color(0xffFFFFFF)),
          ),
          subtitle: Row(
            children: [
              Icon(
                iconName,
                size: 20,
                color: const Color(0xffffffff),
              ),
              const SizedBox(
                width: 5,
              ),
              Text(
                '$subTitle ',
                style: GoogleFonts.montserrat(
                    fontSize: 14,
                    //fontWeight: FontWeight.bold,
                    color: const Color(0xffFFFFFF)),
              ),
            ],
          ),
          trailing: InkWell(
            onTap: () {},
            child: Container(
              width: 110,
              decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xffFFFFFF)),
                  borderRadius: BorderRadius.circular(6)),
              child: Padding(
                padding: const EdgeInsets.all(5.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'View all ',
                      style: GoogleFonts.montserrat(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xffFFFFFF)),
                    ),
                    const Icon(
                      Icons.arrow_forward,
                      size: 20,
                      color: Color(0xffffffff),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
