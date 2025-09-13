import 'package:flutter/material.dart';
import 'package:test_coffee_app/models/my_order_model.dart';
import 'package:test_coffee_app/repo/order__repo.dart';

// class ItemModel extends StatefulWidget {
//   const ItemModel({super.key, required this.item,required this.set});

//   final OrderModel item;
//   final Widget set;
//   @override
//   State<ItemModel> createState() => _ItemModelState();
// }

// class _ItemModelState extends State<ItemModel> {
//   @override
//   Widget build(BuildContext context) {
//     return   }
// }

class ItemModel extends StatefulWidget {
  const ItemModel({super.key, required this.item, required this.set});

  final OrderModel item;
  final dynamic set;

  @override
  State<ItemModel> createState() => _ItemModelState();
}

class _ItemModelState extends State<ItemModel> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 10),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  SizedBox(
                    height: 52,
                    width: 52,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        widget.item.image,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  SizedBox(width: 15),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text(
                        widget.item.title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        widget.item.ingredients[0],
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
              Row(
                children: [
                  InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () {
                      if (widget.item.count != 1) {
                        OrderRepo().minusCount(widget.item.id);
                      } else {
                        OrderRepo().removeFromList(widget.item);
                      }
                      setState(() {});
                      widget.set(() {});
                    },
                    child: Container(
                      height: 28,
                      width: 28,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade200),
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Icon(Icons.remove, size: 14),
                    ),
                  ),
                  SizedBox(width: 15),
                  Text(
                    widget.item.count.toString(),
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                  ),
                  SizedBox(width: 15),
                  InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () {
                      OrderRepo().addCount(widget.item);
                      setState(() {});
                      widget.set(() {});
                    },
                    child: Container(
                      height: 28,
                      width: 28,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade200),
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Icon(Icons.add, size: 14),
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: 12),
          Divider(thickness: 4, color: Colors.grey.shade200),
        ],
      ),
    );
  }
}
