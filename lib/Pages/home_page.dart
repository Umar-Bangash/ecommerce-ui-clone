import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:stylish/Models/category.dart';
import 'package:stylish/Models/trend_item.dart';
import 'package:stylish/components/promotional_widget.dart';
import 'package:stylish/components/itemframe.dart';
import 'package:stylish/components/shopCard.dart';
import 'package:stylish/components/utils.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _pageController = PageController();
  final _scrollController = ScrollController();
  @override
  void dispose() {
    _pageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.020,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: TextFormField(
                decoration: InputDecoration(
                    enabledBorder: OutlineInputBorder(
                        borderSide: const BorderSide(color: Color(0xffFFFFFF)),
                        borderRadius: BorderRadius.circular(12)),
                    hintText: 'Search any products...',
                    hintStyle: const TextStyle(
                      color: Color(0xffbbbbbb),
                      fontSize: 14,
                    ),
                    filled: true,
                    fillColor: const Color(0xffFFFFFF),
                    border: InputBorder.none,
                    prefixIcon: const Icon(
                      Icons.search,
                      color: Color(0xffbbbbbb),
                    ),
                    suffixIcon: const Icon(
                      Icons.mic,
                      color: Color(0xffbbbbbb),
                    )),
              ),
            ),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 25.0, vertical: 10),
              child: Row(
                children: [
                  Text(
                    'All Featured',
                    style: GoogleFonts.montserrat(
                        fontSize: 18,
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
            Padding(
              padding: const EdgeInsets.only(left: 20.0),
              child: Container(
                height: 100,
                decoration: const BoxDecoration(
                    color: Color(0xffffffff),
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        bottomLeft: Radius.circular(10))),
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: shopModel.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(top: 10.0),
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 10),
                            child: Column(
                              children: [
                                Container(
                                  height: 60,
                                  decoration: const BoxDecoration(
                                    shape: BoxShape.circle,
                                  ),
                                  child: Image.asset(
                                      shopModel[index].categoryImagePath),
                                ),
                                const SizedBox(
                                  height: 6,
                                ),
                                Text(
                                  shopModel[index].categoryName,
                                  style: GoogleFonts.montserrat(
                                    fontSize: 10,
                                    color: const Color(0xff000000),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.020,
            ),
            Container(
                decoration: BoxDecoration(
                  //color: const Color(0xff000000),
                  borderRadius: BorderRadius.circular(20),
                ),
                width: 400,
                height: 200,
                child: PageView(
                  controller: _pageController,
                  scrollDirection: Axis.horizontal,
                  children: const [
                    ShopCard(),
                    ShopCard(),
                    ShopCard(),
                  ],
                )),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.010,
            ),
            SmoothPageIndicator(
              controller: _pageController,
              count: 3,
              effect: ScrollingDotsEffect(
                  dotColor: Colors.grey.shade400,
                  activeDotColor: const Color(0xffffa3b3),
                  dotHeight: 10,
                  dotWidth: 10),
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.020,
            ),
            const PromotionalWidget(
              titleText: 'Deal of the Day',
              iconName: Icons.alarm,
              subTitle: '22h 55m 20s remaining ',
              color: Color(0xff4392F9),
            ), // ListTile
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.015,
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ItemFrame(
                      imagePath: 'lib/images/kourta.png',
                      titleText: 'Women Printed Kourta',
                      descriptionText:
                          'Neque porro quisquam est qui dolorem ipsum quia',
                      itemPrice: 1500,
                      ratingStar: 'lib/images/star.png',
                      ratingPoints: 200000),
                  ItemFrame(
                      imagePath: 'lib/images/wshoe.png',
                      titleText: 'HRX by Hrithik Roshan',
                      descriptionText:
                          'Neque porro quisquam est qui dolorem ipsum quia',
                      itemPrice: 2000,
                      ratingStar: 'lib/images/star.png',
                      ratingPoints: 300000)
                ],
              ),
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.015,
            ),
            specialOffer(), // for special offer listile in home page.
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.015,
            ),
            advertismentCard(),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.015,
            ),
            const PromotionalWidget(
                titleText: 'Trending Products',
                subTitle: 'Last Date 29/02/22',
                iconName: Icons.calendar_today,
                color: Color(0xffFD6E87)),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.020,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Stack(
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.27,
                    child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: trenItemList.length,
                        itemBuilder: (context, index) {
                          return Row(
                            children: [
                              Container(
                                height: 220,
                                width: 160,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: const Color(0xffFFFFFF),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Image.asset(trenItemList[index].imagePath),
                                    const SizedBox(
                                      height: 8,
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10.0),
                                      child: Text(
                                        trenItemList[index].itemName,
                                        style: GoogleFonts.montserrat(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                            color: const Color(0xff000000)),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10),
                                      child: Text(
                                        trenItemList[index].itemDescription,
                                        style: GoogleFonts.montserrat(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                            color: const Color(0xff000000)),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.only(
                                          left: 10.0, top: 5.0),
                                      child: Text(
                                        '₹${trenItemList[index].offerPrice.toString()}',
                                        style: GoogleFonts.montserrat(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                            color: const Color(0xff000000)),
                                      ),
                                    ),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10.0),
                                      child: Row(
                                        children: [
                                          Text(
                                            '₹${trenItemList[index].deprecatedPrice.toString()}',
                                            style: GoogleFonts.montserrat(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600,
                                                color: const Color(0xffbbbbbb)),
                                          ),
                                          const SizedBox(
                                            width: 10,
                                          ),
                                          Text(
                                            trenItemList[index].offerPercentage,
                                            style: GoogleFonts.montserrat(
                                                fontSize: 12,
                                                color: const Color(0xffF83795)),
                                          )
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                width: 10,
                              )
                            ],
                          );
                        }),
                  ),
                  Positioned(
                    right: 20,
                    top: 90,
                    child: InkWell(
                      onTap: () => _scrollController.animateTo,
                      child: Image.asset(
                        'lib/images/arrow.png',
                        height: 50,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Image.asset('lib/images/summer.png'),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: ListTile(
                tileColor: const Color(0xffFFFFFF),
                title: Text(
                  'New Arrivals',
                  style: GoogleFonts.montserrat(
                      fontSize: 20, fontWeight: FontWeight.w500),
                ),
                subtitle: Text(
                  'Summer’ 25 Collections',
                  style: GoogleFonts.montserrat(
                      fontSize: 14, color: const Color(0xff000000)),
                ),
                trailing: InkWell(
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
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.015,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 20.0),
              child: Container(
                decoration: const BoxDecoration(
                    color: Color(0xffFFFFFF),
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(12),
                        bottomLeft: Radius.circular(12))),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 15.0),
                        child: Text(
                          'Sponsered',
                          style: GoogleFonts.montserrat(
                              fontSize: 20, fontWeight: FontWeight.w500),
                        ),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 15.0),
                        child: Image.asset('lib/images/50%.png'),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 15.0),
                        child: Text(
                          'up to 50% off',
                          style: GoogleFonts.montserrat(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
