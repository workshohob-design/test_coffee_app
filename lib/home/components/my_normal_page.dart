import 'package:flutter/material.dart';
import 'package:test_coffee_app/my_colors.dart';
import 'package:test_coffee_app/home/components/my_product_model.dart';
import 'package:test_coffee_app/app_models/my_page_viwe.dart';
import 'package:test_coffee_app/models/my_coffee_model.dart';
// import 'package:test_coffee_app/home/pages/details_page.dart';
// import 'package:test_coffee_app/repo/bag_list.dart';

// ignore: must_be_immutable
class NormalPage extends StatefulWidget {
  NormalPage({super.key, required this.coffees, required this.isHot});
  List<CoffeeModel> coffees;
  final bool isHot;
  @override
  State<NormalPage> createState() => _NormalPageState();
}

class _NormalPageState extends State<NormalPage> {
  List<String> HotTypes = [
    "All",
    "Americano",
    "Espresso",
    "Macchiato",
    "Mocha",
    "Chocolate",
    "Latte",
  ];

  List<String> ColdTypes = [
    "All",
    "Espresso",
    "Brew",
    "Frappuccino",
    "Nitro",
    "Mazagran",
    "Banana ",
    "Strawberry ",
    "Apple ",
    "Sprinkle  ",
  ];

  List<CoffeeModel> items = [];
  int index = 0;

  void filterItems() {
    if (index == 0) {
      items = widget.coffees;
    } else {
      if (widget.isHot) {
        items = widget.coffees.isNotEmpty
            ? List.from(
                widget.coffees.where(
                  (json) => json.title.contains(HotTypes[this.index]),
                ),
              )
            : [];
      } else {
        items = widget.coffees.isNotEmpty
            ? List.from(
                widget.coffees.where(
                  (json) => json.title.contains(ColdTypes[this.index]),
                ),
              )
            : [];
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    filterItems();
    return Column(
      children: [
        MyPageViwe(),

        SizedBox(
          height: 35,
          child: ListView.builder(
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            itemCount: widget.isHot ? HotTypes.length : ColdTypes.length,
            itemBuilder: (context, index) {
              return InkWell(
                onTap: () {
                  this.index = index;
                  setState(() {});
                },
                child: Container(
                  margin: EdgeInsets.only(left: 20),
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: this.index == index
                        ? AppColors.mainColor
                        : Colors.white,
                  ),
                  child: Center(
                    child: Text(
                      widget.isHot ? HotTypes[index] : ColdTypes[index],
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: index == this.index
                            ? Colors.white
                            : Colors.black,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        items.isNotEmpty
            ? Padding(
                padding: const EdgeInsets.all(20.0),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: items.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisExtent: 250,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                  ),
                  itemBuilder: (context, index) {
                    return ProductModel(item: items[index]);
                  },
                ),
              )
            : Container(height: 200, child: Center(child: Text("Empty"))),
      ],
    );
  }
}
