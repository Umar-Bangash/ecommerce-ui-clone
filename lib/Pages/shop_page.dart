import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:stylish/components/itemframe.dart';
import 'package:stylish/components/utils.dart';

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  final _pageController = PageController();
  int selectedSize = 6;
  void selectSize(int size) {
    setState(() {
      selectedSize = size;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
            onPressed: () => Get.back(),
            icon: const Icon(Icons.arrow_back_ios)),
        actions: [
          IconButton(
              onPressed: () {}, icon: const Icon(Icons.shopping_cart_outlined))
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: SizedBox(
                  width: double.maxFinite,
                  height: 213,
                  child: PageView(
                    controller: _pageController,
                    scrollDirection: Axis.horizontal,
                    children: [
                      _buildImage(),
                      _buildImage(),
                      _buildImage(),
                      _buildImage(),
                    ],
                  )),
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.010,
            ),
            SmoothPageIndicator(
              controller: _pageController,
              count: 4,
              effect: ScrollingDotsEffect(
                  dotColor: Colors.grey.shade400,
                  activeDotColor: const Color(0xffF83758),
                  dotHeight: 10,
                  dotWidth: 10),
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.015),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                children: [
                  Text(
                    'Size: $selectedSize UK',
                    style: GoogleFonts.montserrat(
                        fontSize: 14, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.010),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                children: [
                  SizeCard(
                    size: 6,
                    isSelected: selectedSize == 6,
                    onTap: () => selectSize(6),
                  ),
                  SizeCard(
                    size: 7,
                    isSelected: selectedSize == 7,
                    onTap: () => selectSize(7),
                  ),
                  SizeCard(
                    size: 8,
                    isSelected: selectedSize == 8,
                    onTap: () => selectSize(8),
                  ),
                  SizeCard(
                    size: 9,
                    isSelected: selectedSize == 9,
                    onTap: () => selectSize(9),
                  ),
                  SizeCard(
                    size: 10,
                    isSelected: selectedSize == 10,
                    onTap: () => selectSize(10),
                  ),
                ],
              ),
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.010),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                children: [
                  Text(
                    'NIke Sneakers',
                    style: GoogleFonts.montserrat(
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                children: [
                  Text(
                    'Vision Alta Men’s Shoes Size (All Colours)',
                    style: GoogleFonts.montserrat(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                children: [
                  for (int i = 0; i < 5; i++)
                    const Icon(
                      Icons.star,
                      size: 20,
                      color: Colors.grey,
                    ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(
                    '56,890',
                    style: GoogleFonts.montserrat(
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey),
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                children: [
                  Text(
                    '₹2,999',
                    style: GoogleFonts.montserrat(
                        fontSize: 14, color: const Color(0xff808488)),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(
                    '₹1,500',
                    style: GoogleFonts.montserrat(
                        fontSize: 14, color: const Color(0xff000000)),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Text(
                    '50% Off',
                    style: GoogleFonts.montserrat(
                        fontSize: 14,
                        color: const Color(0xffFA7189),
                        fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                children: [
                  Text(
                    'Products Details:',
                    style: GoogleFonts.montserrat(
                        fontSize: 14,
                        color: const Color(0xff000000),
                        fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                        'Perhaps the most iconic sneaker of all-time, this original "Chicago"? colorway is the cornerstone to any sneaker collection. Made famous in 1985 by Michael Jordan, the shoe has stood the test of time, becoming the most famous colorway of the Air Jordan 1. This 2015 release saw the ...More'),
                  )
                ],
              ),
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.010),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                children: [
                  customerService(
                      iconName: Icons.location_on_outlined,
                      serviceName: 'Nearset Store'),
                  customerService(
                      iconName: Icons.lock_outline, serviceName: 'VIP'),
                  customerService(
                      iconName: Icons.policy_outlined,
                      serviceName: 'Return Policy')
                ],
              ),
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.010),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                children: [
                  Image.asset(
                    'lib/images/cart.png',
                    height: 40,
                    width: 137,
                  ),
                  const SizedBox(
                    width: 15,
                  ),
                  Image.asset(
                    'lib/images/buynow.png',
                    height: 40,
                    width: 137,
                  )
                ],
              ),
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.010),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  discoveryFeature(
                      iconName: Icons.visibility, featureName: 'View Similar'),
                  discoveryFeature(
                      iconName: Icons.add_outlined,
                      featureName: 'Add to Campare')
                ],
              ),
            ),
            const SizedBox(
              height: 4,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                children: [
                  Text(
                    'Similar To',
                    style: GoogleFonts.montserrat(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xff000000)),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Row(
                children: [
                  Text(
                    '285+ items',
                    style: GoogleFonts.montserrat(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xff000000)),
                  ),
                  const Spacer(),
                  featuredCard(
                      cardName: 'Sort', imagePath: 'lib/images/sort.png'),
                  const SizedBox(
                    width: 8,
                  ),
                  featuredCard(
                      cardName: 'Filter', imagePath: 'lib/images/filter.png'),
                ],
              ),
            ),
            const SizedBox(
              height: 8,
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ItemFrame(
                      imagePath: 'lib/images/nike0.png',
                      titleText: 'NIke Sneakers',
                      descriptionText:
                          'Nike Air Jordan Retro 1 Low Mystic Black',
                      itemPrice: 1900,
                      ratingStar: 'lib/images/star.png',
                      ratingPoints: 200000),
                  ItemFrame(
                      imagePath: 'lib/images/nike1.png',
                      titleText: 'NIke Sneakers',
                      descriptionText:
                          'Mid Peach Mocha Shoes For Man White Black Pink S...',
                      itemPrice: 1900,
                      ratingStar: 'lib/images/star.png',
                      ratingPoints: 300000)
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: Image.asset(
        'lib/images/nike.png',
        fit: BoxFit.cover,
      ),
    );
  }
}

Widget customerService(
    {required IconData iconName, required String serviceName}) {
  return Padding(
    padding: const EdgeInsets.only(right: 10.0),
    child: Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(7),
          border: Border.all(
            color: const Color(0xff848088),
          )),
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Row(
          children: [
            Icon(
              iconName,
              size: 15,
              color: const Color(0xff828282),
            ),
            const SizedBox(
              width: 6,
            ),
            Text(
              serviceName,
              style: GoogleFonts.montserrat(
                fontSize: 10,
                color: const Color(0xff828282),
              ),
            )
          ],
        ),
      ),
    ),
  );
}

Widget discoveryFeature(
    {required IconData iconName, required String featureName}) {
  return Padding(
    padding: const EdgeInsets.only(top: 8.0, right: 10),
    child: Container(
      height: 48,
      width: 182,
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xffD9D9D9)),
        borderRadius: BorderRadius.circular(10),
        color: const Color(0xffFFFFFF),
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            Icon(
              iconName,
              size: 25,
            ),
            const SizedBox(
              width: 10,
            ),
            Text(
              featureName,
              style: GoogleFonts.montserrat(
                  fontSize: 14, fontWeight: FontWeight.w500),
            )
          ],
        ),
      ),
    ),
  );
}
