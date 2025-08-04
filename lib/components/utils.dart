import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

InputDecoration fieldDecoration({
  required String hintText,
  required Widget prefixIcon,
  Widget? suffixIcon,
}) {
  return InputDecoration(
    hintText: hintText,
    prefixIcon: prefixIcon,
    suffixIcon: suffixIcon,
    hintStyle:
        GoogleFonts.montserrat(fontSize: 12, color: const Color(0xff676767)),
    filled: true,
    fillColor: const Color(0xfff3f3f3),
    enabled: true,
    enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: Colors.grey.shade600,
        )),
    focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(
          color: Colors.grey.shade600,
        )),
  );
}

Widget buildButton(
    {required String buttonName, required VoidCallback function}) {
  return InkWell(
    onTap: function,
    child: Container(
      height: 55,
      decoration: BoxDecoration(
        color: const Color(0xffF83758),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Center(
        child: Text(
          buttonName,
          style: GoogleFonts.montserrat(
              fontSize: 20,
              color: const Color(0xffFFFFFF),
              fontWeight: FontWeight.w600),
        ),
      ),
    ),
  );
}

Widget socialMedia({required String imagePath}) {
  return Container(
    decoration: BoxDecoration(
        color: const Color.fromARGB(255, 244, 222, 222),
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xfff83758))),
    child: Padding(
      padding: const EdgeInsets.all(12.0),
      child: Center(
        child: Image.asset(
          imagePath,
          height: 25,
        ),
      ),
    ),
  );
}

class BottomBarItem extends StatelessWidget {
  final IconData iconName;
  final String itemName;
  final bool isSelected;
  final VoidCallback onTap;

  const BottomBarItem({
    required this.iconName,
    required this.itemName,
    required this.isSelected,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(
            iconName,
            color: isSelected ? Colors.red : Colors.black,
          ),
          Text(
            itemName,
            style: TextStyle(
              fontSize: 14,
              color: isSelected ? Colors.red : Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}

Widget featuredCard({required String cardName, required String imagePath}) {
  return Container(
    decoration: BoxDecoration(
      color: const Color(0xffffffff),
      borderRadius: BorderRadius.circular(4),
    ),
    child: Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 7),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            cardName,
            style: GoogleFonts.montserrat(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                color: const Color(0xff000000)),
          ),
          Image.asset(imagePath, height: 16)
        ],
      ),
    ),
  );
}

Widget specialOffer() {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20.0),
    child: Container(
      decoration: BoxDecoration(
        color: const Color(0xffFFFFFF),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Image.asset(
              'lib/images/specialoffer.png',
              height: 60,
            ),
            const SizedBox(
              width: 40,
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        'Special Offers',
                        style: GoogleFonts.montserrat(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xff000000)),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Image.asset(
                        'lib/images/emoji.png',
                        height: 20,
                      ),
                    ],
                  ),
                  Text(
                    'We make sure you get the offer you need at best prices',
                    style: GoogleFonts.montserrat(
                        fontSize: 12, color: const Color(0xff000000)),
                  )
                ],
              ),
            ),
            const SizedBox(
              width: 60,
            )
          ],
        ),
      ),
    ),
  );
}

Widget advertismentCard() {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 20.0),
    child: Stack(
      children: [
        Image.asset('lib/images/adscard.png'),
        Positioned(
          top: 35,
          left: 15,
          child: Image.asset(
            'lib/images/highheel.png',
            height: 130,
          ),
        ),
        Positioned(
          top: 40,
          right: 10,
          child: Column(
            children: [
              Text(
                'Flat and Heels',
                style: GoogleFonts.montserrat(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(
                'Stand a chance to get rewarded',
                style: GoogleFonts.montserrat(
                  fontSize: 12,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              InkWell(
                onTap: () {},
                child: Container(
                  width: 110,
                  decoration: BoxDecoration(
                      color: const Color(0xffF83758),
                      border: Border.all(color: const Color(0xffF83758)),
                      borderRadius: BorderRadius.circular(6)),
                  child: Padding(
                    padding: const EdgeInsets.all(5.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Visit now ',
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
            ],
          ),
        ),
      ],
    ),
  );
}

class SizeCard extends StatelessWidget {
  final int size;
  final bool isSelected;
  final VoidCallback onTap;

  const SizeCard({
    super.key,
    required this.size,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 10.0),
      child: InkWell(
        onTap: onTap, // Notify parent on tap
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xffFA7189) : Colors.white,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(color: const Color(0xffFA7189), width: 2),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 9.0, vertical: 7),
            child: Center(
              child: Text(
                '$size UK',
                style: GoogleFonts.montserrat(
                  fontSize: 14,
                  color: isSelected ? Colors.white : const Color(0xffFA7189),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
