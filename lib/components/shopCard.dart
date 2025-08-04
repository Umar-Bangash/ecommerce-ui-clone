import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ShopCard extends StatelessWidget {
  const ShopCard({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.asset(
              'lib/images/shopcard.png',
              fit: BoxFit.cover,
              height: double.infinity,
              width: double.infinity,
            ),
          ),
          Positioned(
            top: 45,
            child: Padding(
              padding: const EdgeInsets.only(left: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '50-40% OFF',
                    style: GoogleFonts.montserrat(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xffFFFFFF)),
                  ),
                  Text(
                    'Now in (product)',
                    style: GoogleFonts.montserrat(
                        fontSize: 14, color: const Color(0xffFFFFFF)),
                  ),
                  Text(
                    'All colours',
                    style: GoogleFonts.montserrat(
                        fontSize: 14, color: const Color(0xffFFFFFF)),
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.015,
                  ),
                  InkWell(
                    onTap: () {},
                    child: Container(
                      decoration: BoxDecoration(
                          border: Border.all(color: const Color(0xffFFFFFF)),
                          borderRadius: BorderRadius.circular(10)),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Text(
                              'Shop Now ',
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
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
