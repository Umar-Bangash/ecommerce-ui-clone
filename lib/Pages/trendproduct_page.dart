import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stylish/Models/trending_products.dart';
import 'package:stylish/components/utils.dart';

class TrendingProductsPage extends StatefulWidget {
  const TrendingProductsPage({super.key});

  @override
  State<TrendingProductsPage> createState() => _TrendingProductsPageState();
}

class _TrendingProductsPageState extends State<TrendingProductsPage> {
  @override
  Widget build(BuildContext context) {
    return Column(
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
                borderRadius: BorderRadius.circular(12),
              ),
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
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25.0, vertical: 10),
          child: Row(
            children: [
              Text(
                '52,082+ Items ',
                style: GoogleFonts.montserrat(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xff000000),
                ),
              ),
              const Spacer(),
              featuredCard(cardName: 'Sort', imagePath: 'lib/images/sort.png'),
              const SizedBox(
                width: 8,
              ),
              featuredCard(
                  cardName: 'Filter', imagePath: 'lib/images/filter.png'),
            ],
          ),
        ),
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.020,
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.65, // Adjust aspect ratio for better fit
              ),
              itemCount: trendProductsModel.length,
              itemBuilder: (context, index) {
                final eachTrendItem = trendProductsModel[index];
                return Padding(
                  padding:
                      const EdgeInsets.only(bottom: 8.0, left: 4, right: 4),
                  child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: const Color(0xffFFFFFF),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Use AspectRatio to control image scaling and avoid overflow
                          AspectRatio(
                            aspectRatio: 1, // Maintain a square aspect ratio
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.asset(
                                eachTrendItem.imagePath,
                                width: double.infinity,
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          // Wrap text widgets with Flexible to avoid overflow
                          Flexible(
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10.0),
                              child: Text(
                                eachTrendItem.titleText,
                                style: GoogleFonts.montserrat(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xff000000),
                                ),
                              ),
                            ),
                          ),
                          // const SizedBox(height: 8),
                          Flexible(
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              child: Text(
                                eachTrendItem.descriptionText,
                                style: GoogleFonts.montserrat(
                                  fontSize: 10,
                                  fontWeight: FontWeight.w500,
                                  color: const Color(0xff000000),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10.0, vertical: 7.0),
                            child: Text(
                              '₹${eachTrendItem.itemPrice.toString()}',
                              style: GoogleFonts.montserrat(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xff000000),
                              ),
                            ),
                          ),
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 10.0),
                            child: Row(
                              children: [
                                for (int i = 0; i < 5; i++)
                                  const Icon(
                                    Icons.star,
                                    color: Colors.grey,
                                    size: 18,
                                  ),
                                const SizedBox(width: 8),
                                Text(
                                  eachTrendItem.ratingPoints.toString(),
                                  style: GoogleFonts.montserrat(
                                    fontSize: 10,
                                    color: const Color(0xffBBBBBB),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      )),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}
