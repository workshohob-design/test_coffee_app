import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:test_coffee_app/app_widget/my_bottom_nav_bar.dart';
import 'package:test_coffee_app/edite/components/model_sheet_for_change.dart';
import 'package:test_coffee_app/models/my_coffee_model.dart';
import 'package:test_coffee_app/repo/coffee_repo.dart';

class ItemModelOfEdite extends StatelessWidget {
  ItemModelOfEdite({super.key, required this.item});
  final CoffeeModel item;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 8),
      child: Dismissible(
        onDismissed: (direction) {
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                backgroundColor: Colors.white,
                title: Text("Are you sure"),
                actions: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text("Clean"),
                  ),
                  TextButton(
                    onPressed: () {
                      CoffeeRepo().deleteProduct(
                        item.id.toString(),
                        IsHot().type(),
                      );
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => BottomNavBar(index: 3),
                        ),
                        (route) => false, // Remove all routes
                      );
                    },
                    child: Text(
                      "Yes",
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        color: Colors.redAccent,
                      ),
                    ),
                  ),
                ],
              );
            },
          );
        },
        key: Key(item.title),
        direction: DismissDirection.endToStart,
        background: Container(
          decoration: BoxDecoration(
            color: Colors.red,
            borderRadius: BorderRadius.circular(16),
          ),
          alignment: Alignment.centerRight,
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Icon(Icons.delete, color: Colors.white),
        ),
        child: Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [BoxShadow(blurRadius: 5, color: Colors.grey)],
          ),
          height: 100,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  SizedBox(
                    height: 80,
                    width: 80,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.network(item.image, fit: BoxFit.cover),
                    ),
                  ),
                  SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        item.title,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        item.ingredients[0],
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
              IconButton(
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    backgroundColor: Colors.white,
                    showDragHandle: true,
                    scrollControlDisabledMaxHeightRatio:         MediaQuery.of(context).size.height - 150,
                    builder: (context) => ModelSheetForChange(item:item),
                  );
                },
                icon: Icon(Icons.edit_note_outlined, size: 25),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
