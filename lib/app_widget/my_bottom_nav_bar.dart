import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:test_coffee_app/edite/pages/my_edite_page.dart';
import 'package:test_coffee_app/favorite/pages/my_favorite_page.dart';
import 'package:test_coffee_app/my_colors.dart';
import 'package:test_coffee_app/home/pages/my_home_page.dart';
import 'package:test_coffee_app/order/order_page.dart';

class BottomNavBar extends StatefulWidget {
  const BottomNavBar({super.key, required this.index});
  final int index;
  @override
  State<BottomNavBar> createState() => _BottomNavBarState();
}

class _BottomNavBarState extends State<BottomNavBar> {
  List pages = [HomePage(), OrderPage(), MyFavoritePage(), MyEditePage()];
  int currentIndex = 3;
  
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
        currentIndex = widget.index;

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: pages[currentIndex],
      floatingActionButton: Container(
        margin: EdgeInsets.only(left: 32),
        height: 80,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
          boxShadow: [BoxShadow(blurRadius: 20, color: Colors.black26)],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            InkWell(
              onTap: () {
                currentIndex = 0;
                setState(() {});
              },
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  boxShadow: currentIndex == 0
                      ? [BoxShadow(blurRadius: 5, color: Colors.grey)]
                      : [],

                  borderRadius: BorderRadius.circular(20),
                  color: currentIndex == 0 ? AppColors.mainColor : Colors.white,
                ),
                child: Center(
                  child: Image(
                    image: AssetImage(
                      currentIndex == 0
                          ? "lib/assets/home_w.png"
                          : "lib/assets/home_b.png",
                    ),
                  ),
                ),
              ),
            ),
            InkWell(
              onTap: () {
                currentIndex = 1;
                setState(() {});
              },
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  boxShadow: currentIndex == 1
                      ? [BoxShadow(blurRadius: 5, color: Colors.grey)]
                      : [],
                  borderRadius: BorderRadius.circular(20),
                  color: currentIndex == 1 ? AppColors.mainColor : Colors.white,
                ),
                child: Center(
                  child: Image(
                    image: AssetImage(
                      currentIndex == 1
                          ? "lib/assets/cup_w.png"
                          : "lib/assets/cup_b.png",
                    ),
                  ),
                ),
              ),
            ),
            InkWell(
              onTap: () {
                currentIndex = 2;
                setState(() {});
              },
              child: Container(
                height: 80,
                width: 80,
                decoration: BoxDecoration(
                  boxShadow: currentIndex == 2
                      ? [BoxShadow(blurRadius: 5, color: Colors.grey)]
                      : [],

                  borderRadius: BorderRadius.circular(20),
                  color: currentIndex == 2 ? AppColors.mainColor : Colors.white,
                ),
                child: Center(
                  child: Image(
                    image: AssetImage(
                      currentIndex == 2
                          ? "lib/assets/heart.png"
                          : "lib/assets/heart.png",
                    ),
                  ),
                ),
              ),
            ),
            InkWell(
              onTap: () {
                currentIndex = 3;
                setState(() {});
              },
              child: Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  boxShadow: currentIndex == 3
                      ? [BoxShadow(blurRadius: 5, color: Colors.grey)]
                      : [],
                  borderRadius: BorderRadius.circular(20),
                  color: currentIndex == 3 ? AppColors.mainColor : Colors.white,
                ),
                child: Center(
                  child: Image(
                    image: AssetImage(
                      currentIndex == 3
                          ? "lib/assets/bell.png"
                          : "lib/assets/bell.png",
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
