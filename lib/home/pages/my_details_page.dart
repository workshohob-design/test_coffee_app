import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:test_coffee_app/my_colors.dart';
import 'package:test_coffee_app/models/my_coffee_model.dart';
import 'package:test_coffee_app/repo/favorite_repo.dart';

class DetailsPage extends StatefulWidget {
  const DetailsPage({super.key, required this.item});
  final CoffeeModel item;
  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  int index = 0;
  bool isLike = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    FavoriteRepo().getLists().forEach((json) {
      if (json.id == widget.item.id) {
        isLike = true;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.mainColor,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: Colors.white),
        ),
        centerTitle: true,
        title: Text(
          "Details",
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        actions: [
          IconButton(
            onPressed: () {
              if (isLike == false) {
                FavoriteRepo().addToItems(widget.item);
                isLike = !isLike;
                setState(() {});
              } else {
                FavoriteRepo().removeFromList(widget.item);
                isLike = !isLike;
                setState(() {});
              }
            },
            icon: Icon(
              isLike == true ? Icons.favorite : Icons.favorite_border,
              color: isLike == true
                  ? Colors.redAccent
                  : Colors.white,
            ),
          ),
        ],
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 230,
              width: double.infinity,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: Image.network(widget.item.image, fit: BoxFit.cover),
              ),
            ),
            SizedBox(height: 20),
            Text(
              widget.item.title,
              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 22),
            ),
            SizedBox(height: 5),
            Text(
              widget.item.ingredients[0],
              style: TextStyle(color: Colors.grey),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.star, color: Colors.amber, size: 20),
                    Text(
                      "5.0",
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: Colors.grey.shade100,
                      ),
                      height: 44,
                      width: 44,
                      child: Center(
                        child: Icon(
                          Icons.coffee_maker,
                          color: AppColors.mainColor,
                        ),
                      ),
                    ),
                    SizedBox(width: 10),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: Colors.grey.shade100,
                      ),
                      height: 44,
                      width: 44,
                      child: Center(
                        child: Icon(
                          Icons.local_drink,
                          color: AppColors.mainColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(height: 15),
            Divider(),
            SizedBox(height: 3),
            Text(
              "Description",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
            ),
            SizedBox(height: 8),
            Text(widget.item.description, style: TextStyle(color: Colors.grey)),
            SizedBox(height: 25),
            Text(
              "Size",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                InkWell(
                  onTap: () {
                    index = 0;
                    setState(() {});
                  },
                  child: Container(
                    width: 110,
                    height: 40,
                    decoration: BoxDecoration(
                      color: index == 0 ? AppColors.mainColor50 : Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: index != 0 ? Colors.grey : AppColors.mainColor,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        "S",
                        style: TextStyle(
                          color: index == 0 ? AppColors.mainColor : Colors.grey,
                        ),
                      ),
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    index = 1;
                    setState(() {});
                  },
                  child: Container(
                    width: 110,
                    height: 40,
                    decoration: BoxDecoration(
                      color: index == 1 ? AppColors.mainColor50 : Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: index != 1 ? Colors.grey : AppColors.mainColor,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        "M",
                        style: TextStyle(
                          color: index == 1 ? AppColors.mainColor : Colors.grey,
                        ),
                      ),
                    ),
                  ),
                ),
                InkWell(
                  onTap: () {
                    index = 2;
                    setState(() {});
                  },
                  child: Container(
                    width: 110,
                    height: 40,
                    decoration: BoxDecoration(
                      color: index == 2 ? AppColors.mainColor50 : Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: index != 2 ? Colors.grey : AppColors.mainColor,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        "L",
                        style: TextStyle(
                          color: index == 2 ? AppColors.mainColor : Colors.grey,
                        ),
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
