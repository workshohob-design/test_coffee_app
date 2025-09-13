import 'package:flutter/material.dart';
import 'package:test_coffee_app/my_colors.dart';
import 'package:test_coffee_app/models/my_coffee_model.dart';
import 'package:test_coffee_app/home/pages/my_details_page.dart';
import 'package:test_coffee_app/models/my_order_model.dart';
import 'package:test_coffee_app/repo/order__repo.dart';
// import 'package:test_coffee_app/repo/bag_list.dart';

class ProductModel extends StatefulWidget {
  const ProductModel({super.key, required this.item});

  final CoffeeModel item;

  @override
  State<ProductModel> createState() => _ProductModelState();
}

class _ProductModelState extends State<ProductModel> {
  bool has = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    OrderRepo().getLists().forEach((json) {
      if (json.id == widget.item.id) {
        has = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => DetailsPage(item: widget.item),
          ),
        );
      },
      child: Container(
        padding: EdgeInsets.all(14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.white,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 140,
              width: double.infinity,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image(
                  image: NetworkImage(widget.item.image),
                  fit: BoxFit.cover,
                ),
              ),
            ),
            SizedBox(height: 5),
            Text(
              widget.item.title,
              style: TextStyle(
                overflow: TextOverflow.ellipsis,
                fontSize: 16,
                color: Colors.black,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              widget.item.ingredients[0],
              style: TextStyle(fontSize: 12, color: Colors.grey),
            ),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "\$ ${widget.item.price}",
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.black,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                InkWell(
                  onTap: () {
                    if (has == false) {
                      OrderRepo().addToItems(OrderModel.fromJson(widget.item));
                      has = true;
                    } else {
                      OrderRepo().removeFromList(
                        OrderModel.fromJson(widget.item),
                      );
                      has = false;
                    }

                    setState(() {});
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: has == true ? Colors.white : AppColors.mainColor,
                    ),
                    height: 37,
                    width: 37,
                    child: Center(
                      child: Icon(
                        has == true ? Icons.remove : Icons.add,
                        color: has == true ? Colors.black : Colors.white,
                        size: 16,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
