import 'package:flutter/cupertino.dart';
import 'package:test_coffee_app/home/components/my_product_model.dart';
import 'package:test_coffee_app/models/my_coffee_model.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key, required this.title, required this.coffees});
  final String title;
  final List<CoffeeModel> coffees;
  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  List<CoffeeModel> items = [];

  void filterItems() {
    items = widget.coffees.isNotEmpty
        ? List.from(
            widget.coffees.where(
              (json) =>
                  json.title.toLowerCase().contains(widget.title.toLowerCase()),
            ),
          )
        : [];
  }

  @override
  Widget build(BuildContext context) {
    filterItems();
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: items.isNotEmpty
          ? GridView.builder(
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
            )
          : Center(child: Text("Empty")),
    );
  }
}
