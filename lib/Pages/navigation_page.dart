import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:stylish/Pages/home_page.dart';
import 'package:stylish/Pages/profile_page.dart';
import 'package:stylish/Pages/shop_page.dart';
import 'package:stylish/Pages/trendproduct_page.dart';
import 'package:stylish/components/utils.dart';

class NavigationPage extends StatefulWidget {
  const NavigationPage({super.key});

  @override
  _NavigationPageState createState() => _NavigationPageState();
}

class _NavigationPageState extends State<NavigationPage> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  final List<Widget> _pages = const [HomePage(), TrendingProductsPage()];
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          appBar: _selectedIndex == 0
              ? buildAppBar(
                  callfunction: () => Get.to(() => const ProfilePage()),
                )
              : _selectedIndex == 1
                  ? buildAppBar()
                  : null,
          body: _pages[_selectedIndex],
          bottomNavigationBar: BottomAppBar(
            color: Colors.white60,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                BottomBarItem(
                  iconName: Icons.home,
                  itemName: 'Home',
                  isSelected: _selectedIndex == 0,
                  onTap: () => _onItemTapped(0),
                ),
                const SizedBox(
                  width: 40,
                ),
                BottomBarItem(
                  iconName: Icons.favorite_outline,
                  itemName: 'Whislist',
                  isSelected: _selectedIndex == 1,
                  onTap: () => _onItemTapped(1),
                ),
                const Spacer(),
                BottomBarItem(
                  iconName: Icons.search,
                  itemName: 'Search',
                  isSelected: _selectedIndex == 2,
                  onTap: () => _onItemTapped(2),
                ),
                const SizedBox(
                  width: 40,
                ),
                BottomBarItem(
                  iconName: Icons.settings_outlined,
                  itemName: 'Settings',
                  isSelected: _selectedIndex == 3,
                  onTap: () => _onItemTapped(3),
                ),
              ],
            ),
          ),
          backgroundColor: Colors.grey[200],
        ),
        Positioned(
          bottom: 60,
          left: 175,
          child: Container(
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Color(0xffFFFFFF),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Center(
                child: IconButton(
                    onPressed: () => Get.to(const ShopPage()),
                    icon: const Icon(
                      Icons.shopping_cart_outlined,
                      size: 35,
                    )),
              ),
            ),
          ),
        )
      ],
    );
  }
}

PreferredSizeWidget buildAppBar({final VoidCallback? callfunction}) {
  return AppBar(
    leading: const Icon(Icons.menu),
    title: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          'lib/images/stylish.png',
          height: 35,
        ),
        const SizedBox(
          width: 6,
        ),
        Text(
          'Stylish',
          style: GoogleFonts.montserrat(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: const Color(0xff4392F9)),
        ),
      ],
    ),
    actions: [
      InkWell(
        onTap: callfunction,
        child: Padding(
          padding: const EdgeInsets.only(right: 10.0),
          child: Image.asset(
            'lib/images/person.png',
            height: 35,
          ),
        ),
      ),
    ],
    backgroundColor: const Color(0xffFFFFFF),
  );
}
